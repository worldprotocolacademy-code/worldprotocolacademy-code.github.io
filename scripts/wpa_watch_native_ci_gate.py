"""Read-only classifier for native WPA Watch PR workflow runs.

workflow_dispatch results are not PR approval or required native checks.
An absent/blocked run can never be a pass. No API write, approval or merge here.
"""
import argparse
import json
import re
import sys

REQUIRED = frozenset(
    ".github/workflows/" + path for path in (
        "translator-quality.yml",
        "research-production-pipeline-ci.yml",
        "virtual-sande-v35-2-connected-vessels-ci.yml",
        "site-quality.yml",
        "wpa-publication-canonical-guard.yml",
        "wpa-i18n-audit.yml",
        "watch-recovery-ci.yml",
        "p1-canonical-sync-watch-ci.yml",
    )
)
FAILURE = {"failure", "cancelled", "timed_out", "startup_failure", "stale",
           "neutral", "skipped"}


def classify(pages, sha, branch, pr, base):
    if (not re.fullmatch(r"[0-9a-f]{40}", sha)
            or not re.fullmatch(r"automation/wpa-watch-[0-9]+-[0-9]+", branch)
            or type(pr) is not int or pr <= 0 or base != "main"):
        raise ValueError("invalid Watch PR scope")
    if not isinstance(pages, list) or not pages:
        raise ValueError("expected paginated GitHub API response")
    latest = {}
    for page in pages:
        if not isinstance(page, dict) or not isinstance(page.get("workflow_runs"), list):
            raise ValueError("invalid workflow run page")
        for run in page["workflow_runs"]:
            if not isinstance(run, dict):
                raise ValueError("invalid workflow run")
            if (run.get("event") != "pull_request" or run.get("head_sha") != sha
                    or run.get("head_branch") != branch):
                continue
            linked = run.get("pull_requests")
            if not isinstance(linked, list):
                raise ValueError("missing PR linkage")
            if not any(isinstance(p, dict) and p.get("number") == pr
                       and isinstance(p.get("head"), dict)
                       and p["head"].get("sha") == sha and p["head"].get("ref") == branch
                       and isinstance(p.get("base"), dict) and p["base"].get("ref") == base
                       for p in linked):
                continue
            path = run.get("path")
            rid, attempt = run.get("id"), run.get("run_attempt")
            if (not isinstance(path, str) or not path.startswith(".github/workflows/")
                    or type(rid) is not int or rid <= 0
                    or type(attempt) is not int or attempt <= 0):
                raise ValueError("invalid native workflow identity")
            path = path.split("@", 1)[0]
            key = (rid, attempt)
            if path not in latest or key > latest[path][0]:
                latest[path] = (key, run)
    # Treat every observed native PR workflow as material, including future
    # additional workflows. Do not count stale attempts or manual dispatches.
    states = []
    for _, run in latest.values():
        status, conclusion = run.get("status"), run.get("conclusion")
        if status == "action_required" or (status == "completed" and conclusion == "action_required"):
            states.append("approval")
        elif status == "completed":
            states.append("success" if conclusion == "success" else "failed")
        elif status in {"queued", "in_progress", "requested", "waiting", "pending"}:
            states.append("pending")
        else:
            raise ValueError("unrecognised native workflow status")
    if "failed" in states:
        return "failed"
    if "approval" in states:
        return "approval_required"
    if REQUIRED.issubset(latest) and all(state == "success" for state in states):
        return "success"
    return "pending"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sha")
    parser.add_argument("branch")
    parser.add_argument("pr", type=int)
    parser.add_argument("base")
    args = parser.parse_args()
    try:
        print(classify(json.load(sys.stdin), args.sha, args.branch, args.pr, args.base))
    except (ValueError, TypeError, KeyError) as exc:
        parser.exit(2, "Native PR evidence invalid or unavailable.\n")


if __name__ == "__main__":
    main()
