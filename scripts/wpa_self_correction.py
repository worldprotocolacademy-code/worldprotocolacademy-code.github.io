#!/usr/bin/env python3
"""Read-only correction audit and isolated, versioned repair candidates. No release."""
from __future__ import annotations
import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import shutil
import subprocess
import sys
import tempfile

POLICY = "data/wpa-self-correction-policy.json"
CONFIG = ".github/wpa-publication-guard/config.json"
REGISTER = "wpaws/protocol-symbols/data/factographic-register-v1.json"
SYMBOL_GUARD = "scripts/wpa-symbols-factographic-guard.cjs"
SYMBOL_TARGETS = ("wpaws/protocol-symbols/index.html", "wpaws/protocol-symbols/data/active-runtime-197.json", "premium-reference-2026.html")
DRAFT_EXT = {".txt", ".md", ".json", ".csv", ".html", ".xml"}
MAX_BYTES = 4_000_000
TITLE = re.compile(r"\bAssoc\. Prof\.\s+(?:Dr\.?\s+)?Sande Smiljanov\b")
STALE_SCOPE = re.compile(r"\b95\s+sovereign\s+states\b", re.I)
GQ_HTML = re.compile(r'\{id:"gq",n:[^\n]*?cap:"(?:Малабо|Malabo)"')
SHA = re.compile(r"[a-f0-9]{64}\Z")
# No shell, network fetch, LLM, deployment, payment or canonical write in this module.

def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()

def dump(obj) -> bytes:
    return (json.dumps(obj, ensure_ascii=False, indent=2, sort_keys=True) + "\n").encode()

def checked_path(root: Path, rel: str, *, existing=True) -> Path:
    if not isinstance(rel, str) or not rel or "\\" in rel or "\x00" in rel:
        raise ValueError("Unsafe relative path")
    pp = PurePosixPath(rel)
    if pp.is_absolute() or any(p in ("", ".", "..") for p in pp.parts) or pp.as_posix() != rel or ":" in rel:
        raise ValueError("Unsafe relative path")
    if any(p.startswith(".") and p != ".github" for p in pp.parts):
        raise ValueError("Hidden path excluded")
    root = root.resolve(strict=True)
    cur = root
    for part in pp.parts:
        cur = cur / part
        if cur.is_symlink():
            raise ValueError("Symlink excluded")
    if not cur.resolve().is_relative_to(root):
        raise ValueError("Path escapes root")
    if existing and not cur.is_file():
        raise ValueError("Missing regular file")
    return cur

def read_json(root, rel):
    return json.loads(checked_path(root, rel).read_text(encoding="utf-8"))

def protected_check(root, cfg):
    errors = []
    protected = cfg.get("protected")
    if not isinstance(protected, dict) or not protected:
        raise ValueError("Missing immutable publication registry")
    for rel, expected in protected.items():
        try:
            if not isinstance(expected, str) or not SHA.fullmatch(expected):
                raise ValueError("Invalid protected hash")
            if sha(checked_path(root, rel).read_bytes()) != expected:
                raise ValueError("Hash mismatch")
        except (OSError, ValueError):
            errors.append({"path": rel, "status": "PROTECTED_HISTORY_BLOCK"})
    return errors

def scan_active(root, policy, protected):
    findings = []
    for rel in policy["active_text_targets"]:
        try:
            p = checked_path(root, rel)
            if p.stat().st_size > MAX_BYTES:
                raise ValueError("File exceeds scan limit")
            raw = p.read_bytes()
            s = raw.decode("utf-8")
        except (OSError, UnicodeError, ValueError):
            findings.append({"path": rel, "rule": "INPUT", "status": "NOT_SCANNED"})
            continue
        checks = [("AUTHOR-TITLE-001", len(TITLE.findall(s))),
                  ("SYMBOLS-SCOPE-001", len(STALE_SCOPE.findall(s)))]
        if rel == SYMBOL_TARGETS[0]:
            checks.append(("SYMBOLS-GQ-001", len(GQ_HTML.findall(s))))
        elif rel == SYMBOL_TARGETS[1]:
            d = json.loads(s)
            checks.append(("SYMBOLS-GQ-001", sum(r.get("id") == "gq" and r.get("capital_mk") in ("Малабо", "Malabo") for r in d.get("records", []))))
        for rule, count in checks:
            if count:
                findings.append({"path": rel, "rule": rule, "occurrences": count,
                                 "sha256": sha(raw), "status": "PROTECTED_REVIEW" if rel in protected else "REVIEW_REQUIRED"})
    return findings

def projection_candidates(root, cfg, outputs):
    allowed = set(cfg["templates"]) | set(cfg["json_projections"])
    changes = {}
    for rel, after in outputs.items():
        if rel not in allowed or rel in cfg["protected"]:
            raise ValueError("Generator attempted an unauthorized or protected target")
        p = checked_path(root, rel)
        before = p.read_bytes()
        if before != after:
            changes[rel] = (before, after, "CANONICAL_PUBLICATION_PROJECTION")
    return changes

def symbols_candidates(root, protected, prepare):
    present = [(root / x).is_file() for x in (REGISTER, SYMBOL_GUARD)]
    if not all(present):
        return {}, {"status": "DEPENDENCY_PENDING" if not any(present) else "INCOMPLETE_DEPENDENCY",
                    "detail": "Factographic register and guard must be present together."}
    try:
        inputs = (REGISTER, SYMBOL_GUARD) + SYMBOL_TARGETS
        originals = {rel: checked_path(root, rel).read_bytes() for rel in inputs}
        if any(rel in protected for rel in SYMBOL_TARGETS):
            raise ValueError("Protected Symbols projection")
        # Copy only known inputs; do not execute arbitrary plan contents.
        with tempfile.TemporaryDirectory(prefix="wpa-symbols-candidate-") as temp:
            tmp = Path(temp)
            for rel, raw in originals.items():
                p = tmp / rel
                p.parent.mkdir(parents=True, exist_ok=True)
                p.write_bytes(raw)
            command = ["node", str(tmp / SYMBOL_GUARD)]
            check = subprocess.run(command, cwd=tmp, capture_output=True, timeout=60)
            if check.returncode == 0:
                return {}, {"status": "PASS", "detail": "Register projection guard passed in isolated copy."}
            if not prepare:
                return {}, {"status": "DRIFT_OR_CHECK_FAILURE", "detail": "Run isolated preparation and review."}
            build = subprocess.run(command + ["--write"], cwd=tmp, capture_output=True, timeout=60)
            post = subprocess.run(command, cwd=tmp, capture_output=True, timeout=60)
            if build.returncode or post.returncode:
                return {}, {"status": "BLOCKED", "detail": "Isolated generation or post-check failed."}
            changes = {}
            for rel in SYMBOL_TARGETS:
                after = checked_path(tmp, rel).read_bytes()
                if after != originals[rel]:
                    changes[rel] = (originals[rel], after, "FACTOGRAPHIC_REGISTER_PROJECTION")
            return changes, {"status": "CANDIDATES_VERIFIED_IN_COPY", "count": len(changes)}
    except (OSError, ValueError, subprocess.SubprocessError):
        return {}, {"status": "BLOCKED", "detail": "Missing runtime, unsafe path or failed execution."}

def draft_candidates(root, plan, protected=()):
    if plan.get("schema_version") != 1 or not isinstance(plan.get("edits"), list):
        raise ValueError("Invalid draft plan schema")
    if not plan["edits"] or len(plan["edits"]) > 100:
        raise ValueError("Require 1–100 explicitly scoped edits")
    changes = {}
    for edit in plan["edits"]:
        rel = edit["path"]
        if rel in changes or rel in protected or PurePosixPath(rel).suffix.lower() not in DRAFT_EXT:
            raise ValueError("Duplicate, protected or unsupported draft target")
        if any(x.startswith(".") for x in PurePosixPath(rel).parts):
            raise ValueError("Hidden draft path")
        p = checked_path(root, rel)
        if p.stat().st_size > MAX_BYTES:
            raise ValueError("Draft too large")
        raw = p.read_bytes()
        expected = edit["before_sha256"]
        if not isinstance(expected, str) or not SHA.fullmatch(expected) or sha(raw) != expected:
            raise ValueError("Draft baseline drift: " + rel)
        before = raw.decode("utf-8")
        old, new = edit["old"], edit["new"]
        count = edit["expected_occurrences"]
        evidence = edit["evidence_ref"]
        if not isinstance(old, str) or not isinstance(new, str) or not old or old == new or len(old) > 20000 or len(new) > 20000:
            raise ValueError("Invalid exact replacement")
        if type(count) is not int or not 1 <= count <= 100 or before.count(old) != count:
            raise ValueError("Draft occurrence mismatch: " + rel)
        if not isinstance(evidence, str) or not evidence.strip():
            raise ValueError("Evidence reference required; not proof of verification")
        after = before.replace(old, new).encode("utf-8")
        if len(after) > MAX_BYTES:
            raise ValueError("Candidate too large")
        if p.suffix.lower() == ".json":
            json.loads(before)
            json.loads(after.decode("utf-8"))
        changes[rel] = (raw, after, "EXACT_DRAFT_REVIEW_CANDIDATE")
    return changes

def reserve_output(root, output, draft_root=None):
    output = output.absolute()
    if output.exists() or output.is_symlink():
        raise ValueError("Output must be a new directory")
    parent = output.parent.resolve(strict=True)
    output = parent / output.name
    for source in [root.resolve()] + ([draft_root.resolve()] if draft_root else []):
        if output.is_relative_to(source) or source.is_relative_to(output):
            raise ValueError("Candidate output must be separate from source roots")
    return output

def package(output, groups, report):
    # Commit a complete candidate directory only after all input checks.
    output = Path(output)
    if output.exists():
        raise ValueError("Output already exists")
    manifest = []
    with tempfile.TemporaryDirectory(prefix=".wpa-candidate-", dir=output.parent) as temp:
        build = Path(temp) / "package"
        build.mkdir()
        for group, changes in groups.items():
            if group not in ("repository", "draft"):
                raise ValueError("Unknown candidate group")
            for rel, (before, after, reason) in sorted(changes.items()):
                for bucket, content in (("before", before), ("after", after)):
                    p = checked_path(build, group + "/" + bucket + "/" + rel, existing=False)
                    p.parent.mkdir(parents=True, exist_ok=True)
                    p.write_bytes(content)
                manifest.append({"group": group, "path": rel, "before_sha256": sha(before),
                                 "after_sha256": sha(after), "reason": reason,
                                 "status": "CANDIDATE_NOT_APPLIED"})
        (build / "manifest.json").write_bytes(dump({"schema_version": 1, "release": "HUMAN_GATE_HOLD",
            "canonical_writes": False, "automatic_publication": False, "commercial_activation": False,
            "entries": manifest, "audit": report}))
        # Do not overwrite an existing package.
        if output.exists():
            raise ValueError("Output already exists")
        build.rename(output)
    return manifest

def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--prepare", type=Path, help="New output directory outside repository and draft roots")
    parser.add_argument("--draft-root", type=Path)
    parser.add_argument("--draft-plan", type=Path)
    args = parser.parse_args(argv)
    try:
        root = args.root.resolve(strict=True)
        policy = read_json(root, POLICY)
        cfg = read_json(root, CONFIG)
        if policy.get("schema_version") != 1 or any(policy.get(x) is not False for x in ("canonical_writes", "automatic_publication", "paid_provider_calls", "commercial_activation")):
            raise ValueError("Invalid correction policy")
        protected = protected_check(root, cfg)
        if protected:
            print(dump({"status": "BLOCKED", "protected_failures": protected}).decode(), end="")
            return 1
        if bool(args.draft_root) != bool(args.draft_plan) or (args.draft_plan and not args.prepare):
            raise ValueError("Draft root and plan require isolated --prepare")
        draft_root = args.draft_root.resolve(strict=True) if args.draft_root else None
        if draft_root and (draft_root.is_relative_to(root) or root.is_relative_to(draft_root)):
            raise ValueError("External editable draft root required")
        output = reserve_output(root, args.prepare, draft_root) if args.prepare else None
        from wpa_publication_guard import generated_files, PROJ
        projected = generated_files(root, read_json(root, PROJ))
        changes = projection_candidates(root, cfg, projected)
        symbols, symbol_status = symbols_candidates(root, cfg["protected"], bool(output))
        if set(changes).intersection(symbols):
            raise ValueError("Overlapping canonical projection ownership")
        changes.update(symbols)
        drafts = draft_candidates(draft_root, json.loads(args.draft_plan.read_text(encoding="utf-8")), cfg["protected"]) if draft_root else {}
        findings = scan_active(root, policy, cfg["protected"])
        report = {"engine": policy["engine"], "state": "REVIEW_CANDIDATE",
                  "protected_files_verified": len(cfg["protected"]),
                  "publication_projections_checked": len(projected),
                  "repository_candidate_count": len(changes), "draft_candidate_count": len(drafts),
                  "active_text_targets": len(policy["active_text_targets"]),
                  "findings": findings, "symbols": symbol_status,
                  "scope": policy["scope"], "automatic_publication": False,
                  "commercial_activation": False, "canonical_writes": False}
        if output:
            package(output, {"repository": changes, "draft": drafts}, report)
            report["package_created"] = True
        print(dump(report).decode(), end="")
        # Findings are review signals, not permission to change originals.
        # Hard errors, protected drift and incomplete dependency are blocking.
        return int(symbol_status["status"] in ("BLOCKED", "INCOMPLETE_DEPENDENCY"))
    except (OSError, ValueError, KeyError, TypeError, ImportError) as exc:
        print(dump({"status": "BLOCKED", "reason": str(exc)}).decode(), end="")
        return 1

if __name__ == "__main__":
    raise SystemExit(main())
