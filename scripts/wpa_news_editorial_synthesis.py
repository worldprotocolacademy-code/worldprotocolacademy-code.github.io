"""WPA NEWS Editorial Synthesis: bounded, data-only reviewer handoff.

No autonomous source verification, paid provider, automatic publication or
execution of downloaded data. Existing editorial QC remains authoritative.
"""
import argparse
import base64
import binascii
import hashlib
import json
import re
from pathlib import Path

from wpa_news_release import validate_pack

SCHEMA = "wpa-news-editorial-input/1.0"
RECORD_PATH = "editorial/wpa-news/review.json"
MAX_RECORD = 128 * 1024
MAX_DRAFT = 1024 * 1024


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read_bounded(path, limit):
    if path.is_symlink() or not path.is_file():
        raise ValueError("Regular local data file required")
    with path.open("rb") as stream:
        data = stream.read(limit + 1)
    if len(data) > limit:
        raise ValueError("Data file exceeds limit")
    return data


def request(raw):
    pack = json.loads(raw)
    day = pack["product_date"]
    validate_pack(pack, day)
    items = []
    for item in pack["source_items"]:
        items.append({
            "source_url": item["original_url"],
            "discovery_title": item["title"],
            "discovery_source": item["source"],
            "published_at": item["published_at"],
            "domain": item["domain"],
            "disposition": "UNREVIEWED",
            "evidence_note": "",
            "evidence_url": "",
            "source_type": "",
            "checked_at": "",
            "facts_mk": "",
            "analysis_mk": "",
        })
    return {
        "schema": SCHEMA, "product_date": day,
        "draft_sha256": sha(raw), "items": items,
        "request_status": "AWAITING_SOURCE_REVIEW",
        "human_gate": "PENDING",
        "source_verification": "NOT_PERFORMED",
        "instructions_mk": (
            "Ова е работен запис, не проверен извор. Прегледајте ја оригиналната "
            "јавна објава или прецизно идентификувана дозволена поткрепа. "
            "За секој извор внесете KEEP или DROP и конкретна доказна белешка. "
            "За KEEP: точен HTTPS доказен линк, време на проверка со временска зона, "
            "official_statement или secondary_report, целосни факти и посебна "
            "оригинална анализа на литературен македонски. Наведете ограничувања "
            "и припишете ги спорните тврдења на нивните извори. "
            "Не пополнувајте неподдржани детали. Недоволно поткрепена тема: DROP. "
            "Избришете ги само информативните полиња по потреба, не менувајте го "
            "отпечатокот на работниот пакет. Нема автоматско објавување."
        ),
    }


def extract_record(response, expected_sha):
    if not re.fullmatch(r"[a-f0-9]{64}", expected_sha):
        raise ValueError("Invalid expected record digest")
    if (not isinstance(response, dict) or response.get("type") != "file"
            or response.get("path") != RECORD_PATH
            or response.get("encoding") != "base64"
            or type(response.get("size")) is not int
            or not 1 <= response["size"] <= MAX_RECORD
            or not isinstance(response.get("content"), str)
            or len(response["content"]) > 2 * MAX_RECORD):
        raise ValueError("Invalid bounded editorial file response")
    try:
        raw = base64.b64decode("".join(response["content"].split()), validate=True)
    except (ValueError, binascii.Error) as exc:
        raise ValueError("Invalid base64 editorial file") from exc
    if len(raw) != response["size"] or sha(raw) != expected_sha:
        raise ValueError("Editorial file length or SHA-256 mismatch")
    review = json.loads(raw)
    if not isinstance(review, dict) or review.get("schema") != SCHEMA:
        raise ValueError("Unexpected editorial record schema")
    return raw


def validate_origin(run, artifacts, name, run_id):
    if (not isinstance(run, dict) or run.get("id") != run_id
            or run.get("path", "").split("@", 1)[0] != ".github/workflows/wpa-media-programmes-production.yml"
            or run.get("status") != "completed"
            or type(run.get("run_number")) is not int):
        raise ValueError("Unrecognised or incomplete production run")
    if run.get("event") == "pull_request":
        permitted = {"wpa-news-live-preview-" + str(run["run_number"])}
    elif run.get("event") in ("schedule", "push", "workflow_dispatch") and run.get("head_branch") == "main":
        permitted = {"wpa-media-" + mode + "-" + str(run["run_number"])
                     for mode in ("daily", "all")}
    else:
        raise ValueError("Unexpected source-run context")
    if name not in permitted:
        raise ValueError("Artifact name is not bound to the production run")
    if not isinstance(artifacts, list) or not artifacts:
        raise ValueError("Missing artifact listing")
    matching = []
    for page in artifacts:
        if not isinstance(page, dict) or not isinstance(page.get("artifacts"), list):
            raise ValueError("Invalid artifact listing")
        matching += [a for a in page["artifacts"] if isinstance(a, dict) and a.get("name") == name]
    if len(matching) != 1:
        raise ValueError("Exact source artifact missing or ambiguous")
    artifact = matching[0]
    if (artifact.get("expired") is not False
            or type(artifact.get("size_in_bytes")) is not int
            or not 1 <= artifact["size_in_bytes"] <= 2*1024*1024
            or type(artifact.get("id")) is not int
            or artifact["id"] <= 0):
        raise ValueError("Source artifact expired or oversized")
    return artifact["id"]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    prepare = sub.add_parser("request")
    prepare.add_argument("--draft", type=Path, required=True)
    prepare.add_argument("--out", type=Path, required=True)
    extract = sub.add_parser("extract-record")
    extract.add_argument("--response", type=Path, required=True)
    extract.add_argument("--sha256", required=True)
    extract.add_argument("--out", type=Path, required=True)
    origin = sub.add_parser("validate-origin")
    origin.add_argument("--run", type=Path, required=True)
    origin.add_argument("--artifacts", type=Path, required=True)
    origin.add_argument("--name", required=True)
    origin.add_argument("--id", type=int, required=True)
    args = parser.parse_args()
    if args.command == "request":
        result = request(read_bounded(args.draft, MAX_DRAFT))
        args.out.write_text(json.dumps(result, ensure_ascii=False, indent=2)+"\n", encoding="utf-8")
        print("AWAITING_SOURCE_REVIEW", result["draft_sha256"], len(result["items"]), "candidate sources")
    elif args.command == "extract-record":
        raw = extract_record(json.loads(read_bounded(args.response, 512*1024)), args.sha256)
        args.out.write_bytes(raw)
    else:
        print(validate_origin(json.loads(read_bounded(args.run, 512*1024)),
                              json.loads(read_bounded(args.artifacts, 2*1024*1024)),
                              args.name, args.id))


if __name__ == "__main__":
    main()
