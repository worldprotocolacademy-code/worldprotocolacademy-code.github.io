"""Read-only checks for a working Protocol TV episode. No rendering or publication."""
import argparse
import json
from pathlib import Path
import re

from wpa_news_captions import render_vtt
from wpa_news_release import SKOPJE, require, timestamp, valid_source_url

ROUTES = ("episode-master.json", "episode-master.md", "captions-skeleton.vtt", "episode-description.md")
ALIASES = {"Дипломатка", "Дипломат"}
SEGMENTS = ("open", "protocol_clinic", "diplomatic_minute", "flag_check", "security_ceremony", "public_image", "close")


def validate_bundle(directory, expected_date):
    path = Path(directory)
    p = json.loads((path / ROUTES[0]).read_text(encoding="utf-8"))
    require(p.get("schema") == "wpa-protocol-tv-production-pack/1.0", "Invalid TV schema")
    require(p.get("programme_id") == "WPA-PROTOCOL-TV-v1", "Invalid TV programme")
    date = timestamp(p.get("generated_at")).astimezone(SKOPJE).date().isoformat()
    require(date == p.get("episode_date") == expected_date, "Invalid episode date")
    gate = p.get("boundaries", {})
    require(gate.get("automatic_external_publication") is False and all(gate.get(key) is True for key in (
        "canonical_presenter_faces_locked", "final_24_30_minute_script_requires_human_editorial_expansion",
        "human_gate_required_before_recording_or_release", "production_voice_adapter_required",
        "production_avatar_render_required")), "TV recording/release boundary drift")
    require(p.get("human_gate") == "PENDING_HUMAN_REVIEW"
            and p.get("voice_readiness") == "PENDING_APPROVED_RECORDINGS"
            and p.get("video_readiness") == "PENDING_APPROVED_RENDER"
            and p.get("master_language") == "mk", "Draft language or production state drift")
    require(p.get("status") == "EPISODE_MASTER_READY_FOR_HUMAN_LONGFORM_EXPANSION__RENDER_PENDING",
            "Unreviewed episode cannot claim release or recording")
    require({row.get("public_alias") for row in p.get("presenters", {}).values()} == ALIASES,
            "Presenter identity drift")
    canonical = p.get("canonical_input", {})
    age = (timestamp(p["generated_at"]) - timestamp(canonical.get("packet_generated_at"))).total_seconds() / 3600
    require(canonical.get("system") == "WPA Journal Live" and -0.5 <= age <= 8
            and canonical.get("original_sources_authoritative") is True, "Stale or unverified TV input")
    segments = p.get("segments") or []
    require(tuple(s.get("id") for s in segments) == SEGMENTS, "Episode rubric order drift")
    require(p.get("chapter_markers") == [{"label": s["label"], "target_minutes": s["target_minutes"]} for s in segments],
            "Chapter markers do not match the episode")
    files = {name: (path / name).read_text(encoding="utf-8") for name in ROUTES[1:]}
    require(all(files.values()), "Empty episode asset")
    require("Не е снимена или објавена емисија" in files["episode-description.md"], "Missing working-only disclosure")
    seen, spoken = set(), []
    for seg in segments:
        evidence = {}
        for ref in seg.get("source_map", []):
            url = ref.get("url")
            require(valid_source_url(url) and url not in seen and ref.get("source") and ref.get("title"),
                    "Invalid or duplicate segment source")
            seen.add(url)
            evidence[url] = ref["source"]
        prompts, analyses = set(), set()
        for row in seg.get("script", []):
            require(row.get("speaker") in ALIASES and str(row.get("text", "")).strip(), "Invalid TV script line")
            kind = row.get("kind")
            require(kind in {"speech", "editorial_placeholder", "wpa_analysis"}, "Unreviewed source entered dialogue")
            if kind != "speech":
                url = row.get("source_url")
                require(url in evidence and row.get("source") == evidence[url], "TV source attribution mismatch")
                target = prompts if kind == "editorial_placeholder" else analyses
                require(url not in target, "TV duplicate source line")
                target.add(url)
                if kind == "wpa_analysis":
                    require("WPA анализа" in row["text"], "Unlabelled WPA analysis")
            else:
                require(not row.get("source_url"), "Public fact entered general dialogue")
            if kind != "editorial_placeholder":
                spoken.append(row)
        require(set(evidence) == prompts == analyses, "TV per-segment source coverage mismatch")
    shorts = p.get("short_cut_plan") or []
    require(1 <= len(shorts) <= 5 and len({x.get("segment") for x in shorts}) == len(shorts)
            and all(x.get("human_gate") == "REQUIRED" and x.get("segment") in {s["label"] for s in segments[1:]}
                    for x in shorts), "Shorts Human Gate drift")
    wc = sum(len(re.findall(r"\S+", x["text"])) for x in spoken)
    require(p.get("current_script_word_count") == wc and p.get("current_script_runtime_estimate_minutes") == round(wc / 145, 1),
            "TV review estimate does not match speaking lines")
    require(files["captions-skeleton.vtt"] == render_vtt(spoken), "TV captions do not match speaking lines")
    return p


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("directory")
    parser.add_argument("--expected-date", required=True)
    opts = parser.parse_args()
    print("PASS: Protocol TV draft", validate_bundle(opts.directory, opts.expected_date)["episode_date"])
