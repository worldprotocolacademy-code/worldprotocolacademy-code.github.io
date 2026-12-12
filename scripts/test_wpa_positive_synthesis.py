import copy
import hashlib
import tempfile
import unittest
from pathlib import Path

from wpa_institutional_synthesis import DENY, fingerprint
from wpa_positive_synthesis import ENGINE, VALUE_DENY, evaluate, read_input


def signed(report):
    report = copy.deepcopy(report)
    report.pop("report_sha256", None)
    report["report_sha256"] = fingerprint(report)
    return report


class PositiveSynthesisTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.content = "Verified fixture only. A flood occurred. Response plan recorded. Count: 12."
        (self.root / "source.txt").write_text(self.content, encoding="utf-8")
        self.sha = hashlib.sha256(self.content.encode()).hexdigest()
        self.ref = {"path": "source.txt", "sha256": self.sha, "excerpt": "A flood occurred."}
        self.task = {"id": "WPA-test", "key": "FIXTURE", "domain": "research", "priority": "P1",
                     "state": "REVIEW_REQUIRED", "explanation": "Fixture maintenance",
                     "affected_domains": ["research"], "action": "REVIEW_AND_PREPARE_ONLY",
                     "human_gate_required_for_release": True}
        self.core = signed({"algorithm": "WPA_SYNTHESIS_LOOP_R01", "status": "REVIEW_CANDIDATE",
                            "authority": "HUMAN_GATE_HOLD", "governance": {k: False for k in DENY},
                            "domains": [{"id": "research"}], "tasks": [self.task],
                            "inventory": [{"path": "/source.txt", "sha256": self.sha, "status": "SOURCE_PRESENT"}]})

    def row(self, **changes):
        r = {"id": "flood", "domain": "research", "claim": "A flood occurred.", "critical": False,
             "evidence": [copy.deepcopy(self.ref)], "review": "UNREVIEWED",
             "response": {"action": "Review response plan", "owner_role": "Editor", "expected_outcome": "Better context"}}
        r.update(changes)
        return r

    def run_rows(self, rows=(), **kwargs):
        return evaluate(self.root, kwargs.pop("core", self.core),
                        {"schema_version": 1, "candidates": list(rows)}, **kwargs)

    def ledger_for(self, row):
        binding = self.run_rows([row])["candidates"][0]["relevance"]["binding"]
        return {"policy": "R03", "decisions": [{"binding": binding, "votes": [
            {"reviewer": name, "decision": "SUPPORT", "basis": "Test fixture only"}
            for name in ("editor-a", "editor-b")]}]}

    def reviewed(self, row, ledger):
        return self.run_rows([row], ledger=ledger, ledger_digest=fingerprint(ledger))["candidates"][0]

    def test_r03_two_votes_and_binding(self):
        row = self.row()
        ledger = self.ledger_for(row)
        self.assertEqual(self.reviewed(row, ledger)["opportunity"]["state"], "CONSTRUCTIVE_CANDIDATE")
        for change in (dict(claim="No flood occurred."), dict(id="replacement"),
                       dict(evidence=[dict(self.ref, excerpt="Count: 12.")]),
                       dict(response=dict(row["response"], action="Changed action"))):
            self.assertFalse(self.reviewed(dict(row, **change), ledger)["relevance"]["eligible"])
        with self.assertRaises(ValueError):
            self.run_rows([row], ledger=ledger, ledger_digest="0"*64)

    def test_r03_disagreement_and_duplicate(self):
        row = self.row()
        for decision in ("UNKNOWN", "REJECT"):
            ledger = self.ledger_for(row)
            votes = ledger["decisions"][0]["votes"]
            votes[1]["decision"] = decision
            self.assertFalse(self.reviewed(row, ledger)["relevance"]["eligible"])
            votes.pop()
            self.assertFalse(self.reviewed(row, ledger)["relevance"]["eligible"])
        ledger = self.ledger_for(row)
        ledger["decisions"][0]["votes"][1]["reviewer"] = "EDITOR-A"
        with self.assertRaises(ValueError):
            self.reviewed(row, ledger)

    def test_r03_no_self_promotion(self):
        for claim in ("Довербата порасна за 90%.", "Сите се задоволни."):
            row = self.row(claim=claim, review="SUPPORT_RECORDED")
            self.assertFalse(self.run_rows([row])["candidates"][0]["relevance"]["eligible"])
        with self.assertRaises(ValueError):
            self.run_rows([self.row(ledger=self.ledger_for(self.row()))])

    def test_r03_numeric_mismatch_even_with_votes(self):
        for value in ("90%", "12%", "−12", "2", "12,5"):
            row = self.row(claim="Доверба " + value, evidence=[dict(self.ref, excerpt="Count: 12.")])
            self.assertIn("NUMBER_NOT_IN_EXCERPT", self.reviewed(row, self.ledger_for(row))["relevance"]["holds"])

    def test_r03_critical_remains_visible(self):
        row = self.row(critical=True, id="z")
        out = self.run_rows([self.row(id="a", claim="Other"), row])
        self.assertEqual(out["candidates"][0]["id"], "z")
        self.assertIn("CRITICAL_REASON_REQUIRED", out["candidates"][0]["relevance"]["holds"])
        self.assertEqual(out["status"], "BLOCKED")
        self.assertEqual(out["critical_review_queue"], ["z"])
        self.assertEqual(out["reviewed_order"], [])
        row["critical_reason"] = "Public flood warning"
        self.assertTrue(self.reviewed(row, self.ledger_for(row))["relevance"]["eligible"])

    def test_r03_no_hype_bonus(self):
        for prefix in ("", "ШОКАНТНО!!! ", "BREAKING! "):
            out = self.run_rows([self.row(id="z", claim=prefix+"Trust improved."),
                                 self.row(id="a", evidence=[])])
            self.assertEqual([r["id"] for r in out["candidates"]], ["a", "z"])

    def test_r03_veto_and_stale_evidence(self):
        for change in (dict(review="REFUTATION_RECORDED"), dict(review="DISPUTE_RECORDED"),
                       dict(evidence=[]), dict(evidence=[dict(self.ref, sha256="0"*64)])):
            row = self.row(**change)
            self.assertFalse(self.reviewed(row, self.ledger_for(row))["relevance"]["eligible"])

    def r04(self, *, alter=None, ids=None, tamper=False, now="2026-12-12T12:00:00Z",
            identical=False, claim="A flood occurred.", critical=False):
        from wpa_positive_protocolometry import assess, binding, REV7
        target = self.root / REV7
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes((Path(__file__).resolve().parents[1] / REV7).read_bytes())
        other = self.content if identical else "Local reports confirm flooding."
        (self.root / "second.txt").write_text(other, encoding="utf-8")
        sha = hashlib.sha256(other.encode()).hexdigest()
        core = copy.deepcopy(self.core)
        core["inventory"].append(dict(path="second.txt", sha256=sha, status="SOURCE_PRESENT"))
        refs = [self.ref, dict(path="second.txt", excerpt=other, sha256=sha)]
        row = self.row(evidence=refs, claim=claim, critical=critical, critical_reason="Flood risk")
        sources = [dict(url="https://"+host+"/report", origin=host, role=role,
                        published="2026-12-11T12:00:00Z", captured="2026-12-12T10:00:00Z",
                        ref_digest=fingerprint(ref)) for host, role, ref in zip(
                        ("first.example", "second.example"), ("PRIMARY", "CORROBORATING"), refs)]
        dossier = dict(sources=sources, institutions=ids or [], correction_ref="case-1", correction_state="CLEAR")
        votes = self.ledger_for(row)["decisions"][0]["votes"]
        if alter:
            alter(dossier, votes)
        item = dict(id=row["id"], dossier=dossier, binding=binding(row, dossier), votes=votes)
        ledger = dict(policy="R04", decisions=[item])
        if tamper:
            dossier["correction_ref"] = "changed"
        return assess(self.root, signed(core), dict(schema_version=1, candidates=[row]),
                      now, ledger, fingerprint(ledger))

    def test_r04_reviewed_but_never_released(self):
        out = self.r04(ids=["D001"])
        self.assertEqual(out["reviewed_order"], ["flood"])
        self.assertFalse(out["release_authorised"])
        self.assertIsNone(out["precision"])
        self.assertFalse(out["rows"][0]["fact_verified"])

    def test_r04_registry_pending_unknown(self):
        for code in ("D002", "Z999"):
            out = self.r04(ids=[code], critical=True)
            self.assertIn("institution_context", out["rows"][0]["holds"])
            self.assertEqual(out["critical_review_queue"], ["flood"])
            self.assertEqual(out["reviewed_order"], [])

    def test_r04_syndication(self):
        for change in (dict(origin="FIRST.EXAMPLE"), dict(url="https://www.first.example/news"),
                       dict(role="UNKNOWN")):
            out = self.r04(alter=lambda d,v: d["sources"][1].update(change))
            self.assertEqual(out["reviewed_order"], [])
        self.assertEqual(self.r04(identical=True)["reviewed_order"], [])

    def test_r04_time_boundaries(self):
        self.assertTrue(self.r04(now="2026-12-14T10:00:00Z")["reviewed_order"])
        for now in ("2026-12-14T10:00:01Z", "2026-12-12T09:59:59Z"):
            self.assertIn("fresh_at_review", self.r04(now=now)["rows"][0]["holds"])
        old = self.r04(alter=lambda d,v: d["sources"][0].update(published="2026-12-04T10:00:00Z"))
        self.assertEqual(old["reviewed_order"], [])

    def test_r04_correction_and_dissent(self):
        for edit in (lambda d,v: d.update(correction_state="OPEN"),
                     lambda d,v: v[0].update(decision="REJECT"),
                     lambda d,v: d["sources"][0].update(role="CORROBORATING")):
            self.assertEqual(self.r04(alter=edit)["reviewed_order"], [])

    def test_r04_binding_and_numeric_veto(self):
        with self.assertRaises(ValueError):
            self.r04(tamper=True)
        with self.assertRaises(ValueError):
            self.r04(alter=lambda d,v: d["sources"].reverse())
        self.assertIn("NUMBER_NOT_IN_EXCERPT", self.r04(claim="Trust rose by 90%.")["rows"][0]["holds"])

    def test_r04_no_ledger_and_rev7_integrity(self):
        from wpa_positive_protocolometry import assess, REV7
        target = self.root / REV7
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes((Path(__file__).resolve().parents[1] / REV7).read_bytes())
        records = dict(schema_version=1, candidates=[self.row(critical=True)])
        args = (self.root, self.core, records, "2026-12-12T12:00:00Z")
        self.assertEqual(assess(*args)["critical_review_queue"], ["flood"])
        self.assertEqual(assess(*args)["reviewed_order"], [])
        with self.assertRaises(ValueError):
            assess(*args, {"policy": "R04", "decisions": []}, "0"*64)
        target.write_bytes(b"{}")
        with self.assertRaises(ValueError):
            assess(*args)

    def test_r04_discovery_is_not_original_evidence(self):
        from wpa_positive_protocolometry import checks, stamp
        ref = dict(self.ref, path="journal/watch/editorial-queue.json")
        source = dict(url="https://news.example/story", origin="news", role="PRIMARY",
                      published="2026-12-12T09:00:00Z", captured="2026-12-12T10:00:00Z",
                      ref_digest=fingerprint(ref))
        dossier = dict(sources=[source], institutions=[], correction_ref="case-1", correction_state="CLEAR")
        gates, _ = checks(self.row(evidence=[ref]), dossier, stamp("2026-12-12T11:00:00Z"), {})
        self.assertFalse(gates["primary_and_provenance"])

    def test_core_maintenance_preserved_and_no_automatic_release(self):
        report = self.run_rows()
        self.assertEqual(report["maintenance"], [self.task])
        self.assertEqual(report["maintenance_opportunities"][0]["task_id"], self.task["id"])
        self.assertFalse(report["maintenance_opportunities"][0]["automatically_applied"])
        self.assertEqual(report["maintenance_opportunities"][0]["core_report_sha256"], self.core["report_sha256"])
        self.assertEqual(report["governance"], {k: False for k in DENY})
        self.assertFalse(report["release_authorised"])
        self.assertFalse(report["live_verified"])
        self.assertEqual(report["algorithm"], ENGINE)

    def test_critical_negative_first_and_unsupported_positive_not_promoted(self):
        critical = self.row(id="critical", critical=True, response=None)
        opportunity = self.row(id="constructive", claim="Response plan recorded.")
        hype = self.row(id="hype", claim="Wonderful perfect amazing success!", evidence=[])
        out = self.run_rows([hype, opportunity, critical])
        self.assertEqual([r["id"] for r in out["candidates"]], ["critical", "constructive", "hype"])
        self.assertEqual(out["candidates"][2]["truth"]["state"], "EVIDENCE_HOLD")
        self.assertFalse(out["candidates"][1]["truth"]["fact_verified"])

    def test_evidence_exact_local_not_truth(self):
        r = self.run_rows([self.row(review="SUPPORT_RECORDED")])["candidates"][0]
        self.assertEqual(r["truth"]["state"], "EXACT_EVIDENCE_LINKED_REVIEW_REQUIRED")
        self.assertFalse(r["truth"]["reviewer_identity_authenticated"])
        self.assertFalse(r["truth"]["fact_verified"])

    def test_spoofed_domain_or_unregistered_path_held(self):
        for path in ("https://reuters.com.evil.test", "../source.txt", "other.txt"):
            with self.subTest(path=path):
                r = self.run_rows([self.row(evidence=[dict(self.ref, path=path)])])["candidates"][0]
                self.assertEqual(r["truth"]["state"], "EVIDENCE_HOLD")

    def test_source_changed_and_missing_excerpt(self):
        bad = self.run_rows([self.row(evidence=[dict(self.ref, excerpt="Not present")])])
        self.assertEqual(bad["candidates"][0]["truth"]["evidence"][0]["reason"], "EXCERPT_NOT_FOUND")
        (self.root / "source.txt").write_text("Modified")
        changed = self.run_rows([self.row()])
        self.assertEqual(changed["candidates"][0]["truth"]["evidence"][0]["reason"], "SOURCE_CHANGED")

    def test_critical_dispute_retained_and_blocks(self):
        out = self.run_rows([self.row(critical=True, review="DISPUTE_RECORDED")])
        self.assertEqual(out["status"], "BLOCKED")
        self.assertEqual(len(out["candidates"]), 1)
        self.assertEqual(out["candidates"][0]["opportunity"]["state"], "HOLD_OR_CONTEXT_ONLY")

    def test_core_blocker_cannot_be_overridden(self):
        core = signed(dict(self.core, status="BLOCKED", tasks=[dict(self.task, priority="P0")]))
        out = self.run_rows([self.row()], core=core)
        self.assertEqual(out["status"], "BLOCKED")
        self.assertEqual(out["maintenance"][0]["priority"], "P0")

    def test_digest_and_authority_tamper_rejected(self):
        bad = copy.deepcopy(self.core)
        bad["status"] = "BLOCKED"
        with self.assertRaises(ValueError):
            self.run_rows(core=bad)
        bad = signed(dict(self.core, governance=dict(self.core["governance"], automatic_publication=True)))
        with self.assertRaises(ValueError):
            self.run_rows(core=bad)

    def test_scenarios_are_assumptions_not_probability(self):
        row = self.row(scenario={"unit": "participants", "low": 3, "base": 5, "high": 8, "basis": "Illustrative fixture"})
        s = self.run_rows([row])["candidates"][0]["scenario"]
        self.assertEqual(s["status"], "ILLUSTRATIVE_ASSUMPTIONS")
        self.assertIsNone(s["probability"])
        self.assertFalse(s["forecast_verified"])
        for bad in (False, 9):
            row["scenario"]["low"] = bad
            with self.assertRaises(ValueError):
                self.run_rows([row])

    def test_impact_requires_evidence_and_is_never_verified(self):
        impact = {"metric": "completion count", "unit": "exercises", "baseline": 10,
                  "observed": 12, "target": 11, "direction": "INCREASE",
                  "evidence": [dict(self.ref, excerpt="Count: 12.")]}
        r = self.run_rows([self.row(impact=impact)])["candidates"][0]["impact"]
        self.assertEqual(r["delta"], 2)
        self.assertTrue(r["target_reached_reported"])
        self.assertFalse(r["independently_verified"])
        impact["evidence"] = []
        r = self.run_rows([self.row(impact=impact)])["candidates"][0]["impact"]
        self.assertIsNone(r["observed"])
        self.assertIsNone(r["delta"])
        self.assertIsNone(r["target_reached_reported"])

    def test_learning_feedback_and_nonclosure(self):
        row = self.row(feedback={"lesson": "Review the plan", "evidence": [self.ref]})
        first = self.run_rows([row])
        same = self.run_rows([row], previous=first)
        self.assertEqual(same["learning"]["unchanged"], ["flood"])
        self.assertFalse(same["candidates"][0]["feedback"]["automatically_applied"])
        next_report = self.run_rows([], previous=first)
        self.assertEqual(next_report["learning"]["not_observed_not_resolved"], ["flood"])
        self.assertEqual(next_report["learning"]["automatically_resolved"], [])
        self.assertEqual(next_report["learning"]["automatically_ingested"], [])

    def test_duplicate_claim_and_unknown_fields_rejected(self):
        for rows in ([self.row(), self.row(id="same", claim="A FLOOD occurred.")],
                     [self.row(automatic_publication=True)]):
            with self.assertRaises(ValueError):
                self.run_rows(rows)

    def test_value_loop_optional_link_and_no_commercial_authority(self):
        value = signed({"algorithm": "WPA_VALUE_LOOP_R01", "status": "REVIEW_CANDIDATE",
                        "commercial_authority": "HUMAN_GATE_HOLD", "governance": {k: False for k in VALUE_DENY},
                        "release_authorised": False, "live_verified": False, "synthesis_status": "REVIEW_CANDIDATE",
                        "products": [{"id": "product" + str(i), "synthesis_tasks": ["WPA-test"], "state": "REVIEW_REQUIRED",
                                      "source_sha256": self.sha, "actual_revenue_eur": None, "actual_cost_eur": None,
                                      "validated_demand": None} for i in range(10)]})
        out = self.run_rows(value=value)
        self.assertEqual(out["value_loop"]["status"], "LINKED_FOR_REVIEW_ONLY")
        self.assertFalse(out["value_loop"]["commercial_activation"])
        value["products"][0]["actual_revenue_eur"] = 10
        with self.assertRaises(ValueError):
            self.run_rows(value=signed(value))

    def test_deterministic_digest_and_order(self):
        one, two = self.row(), self.row(id="second", claim="A second claim")
        self.assertEqual(self.run_rows([one, two]), self.run_rows([two, one]))
        result = self.run_rows([one])
        self.assertEqual(result, signed(result))

    def test_invalid_json_and_duplicate_keys_rejected(self):
        p = self.root / "input.json"
        for raw in ('{"schema_version":1,"schema_version":2}', '{"x":NaN}'):
            p.write_text(raw)
            with self.assertRaises(ValueError):
                read_input(p)


if __name__ == "__main__":
    unittest.main()
