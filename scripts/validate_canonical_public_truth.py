#!/usr/bin/env python3
from pathlib import Path
import json, sys
ROOT=Path(__file__).resolve().parents[1]; errors=[]
def fail(m): errors.append(m)
def text(r): return (ROOT/r).read_text(encoding="utf-8",errors="replace")
metrics=json.loads(text("data/wpa-canonical-metrics-status.json")); ap=metrics.get("academic_publications",{}); zen=metrics.get("zenodo_doi_corpus",{})
from wpa_publication_guard import counts as publication_counts
current=publication_counts(json.loads(text("data/bibliography-public.json")))
if (ap.get("total"),ap.get("monographs_and_handbooks"),ap.get("doctoral_dissertations"),ap.get("scientific_papers_and_contributions")) != tuple(current[k] for k in ("academic","books","dissertation","papers")): fail("Academic metrics drift from public projection.")
if (zen.get("total_records"),zen.get("working_papers"),zen.get("protocol_notes"),zen.get("global_strategic_plans")) != tuple(current[k] for k in ("total","wp","pn","sr")): fail("Zenodo metrics drift from public projection.")
if zen.get("latest_addition",{}).get("id") != "WP-016":
    # WP-016 is documented in the canonical public-facts corpus, not the metrics corpus.
    facts=json.loads(text("data/wpa-canonical-public-facts.json"))
    if facts.get("zenodo_corpus",{}).get("latest_addition",{}).get("doi") != "10.5281/zenodo.24446404": fail("Published WP-016 must retain its exact Zenodo version DOI.")
if not (ROOT/"scholar/wpa-wp-016.html").exists() or not (ROOT/"scholar/wpa-wp-016.txt").exists(): fail("Published WP-016 requires both Scholar HTML and TXT records.")
latest=ap.get("latest_addition") or {}
if latest.get("scholar_record") != "/scholar/p22.html" or latest.get("academic_record") != "AC-029" or not (ROOT/"scholar/p22.html").exists(): fail("Canonical update requires P22 Scholar evidence.")
if ap.get("reference_addition_p21",{}).get("scholar_record") != "/scholar/p21.html" or not (ROOT/"scholar/p21.html").exists(): fail("Historical P21 Scholar evidence must be retained.")
active=["index.html","institute.html","mk.json","index/mk.json","locales/index/mk.json","locales/locales/index/mk.json","scripts/wpa-about-interactive.js"]
for rel in active:
    if not (ROOT/rel).exists(): continue
    tx=text(rel)
    for token in ["25 публикации (5 монографии","5 монографии и прирачници, 1 докторска дисертација, 19 научни трудови и прилози — 25 публикации","25 publications","Вкупна академска база од 25 публикации.",">5</span><strong>Монографии</strong>"]:
        if token in tx: fail(f"{rel}: stale publication claim: {token}")
    if "со 25+ години институционално искуство со 25+ години институционално искуство" in tx: fail(f"{rel}: duplicate experience phrase")
security=text("security.html")
for token in ["every certificate must be verifiable by QR, SHA-256 hash and digital signature","SHA-256, QR verification, PKI digital signatures and WPA Trust Layer for suspicious attempts."]:
    if token in security: fail(f"security.html overclaim: {token}")
for token in ["Official issuance, public registry, QR verification and PKI signing remain inactive","Human Gate governance is active"]:
    if token not in security: fail(f"security.html missing truth: {token}")
if "https://worldprotocolacademy.mk/student-desk/" in text("sitemap.xml"): fail("Student Desk must not be in sitemap")
if "noindex" not in text("student-desk/index.html").lower(): fail("Student Desk must remain noindex")
pricing=text("scripts/pricing-loader.js")
if "installVirtualSandeFetchResilience" in pricing or "window.fetch =" in pricing: fail("Pricing loader must not own Virtual Sande transport")
if "hasScriptPath" not in pricing: fail("Pricing loader path dedupe missing")
vs=text("scripts/virtual-sande-public-widget.js")
if "var PUBLIC_REQUEST_TIMEOUT_MS = 30000;" not in vs or "}, PUBLIC_REQUEST_TIMEOUT_MS);" not in vs: fail("Virtual Sande bounded 30-second public timeout missing")
if "protocol-bot-workerjs.worldprotocolacademy.workers.dev" in vs: fail("Known-403 legacy endpoint remains in public failover")
wpaws=text("wpaws/index.html")
for token in ["localStorage.setItem('wpaws_claude_key'","localStorage.setItem('wpaws_gpt_key'","slice(0, 690)"]:
    if token in wpaws: fail(f"WPAWS fail-open legacy behavior: {token}")
if "WPAWS_BROWSER_KEYS_DISABLED = true" not in wpaws: fail("WPAWS canonical key guard missing")
state=json.loads(text("data/wpa-runtime-current-state.json"))
if state.get("virtual_sande",{}).get("client_timeout_ms") != 30000: fail("Runtime state must match the bounded public client deadline")
if state.get("virtual_sande",{}).get("legacy_worker_public_failover_active") is not False: fail("Runtime state legacy failover must be false")
if state.get("credentials",{}).get("official_issuance_active") is not False: fail("Runtime state issuance must be false")
if errors:
    print("WPA canonical truth validation FAILED:\n"); [print(f"{i}. {e}") for i,e in enumerate(errors,1)]; sys.exit(1)
print("WPA canonical truth validation passed.")
