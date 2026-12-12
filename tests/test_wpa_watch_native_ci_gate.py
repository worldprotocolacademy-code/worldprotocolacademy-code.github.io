"""Exact-head native Watch workflow gate and actual publisher HOLD path."""
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))
from wpa_watch_native_ci_gate import classify, REQUIRED

SHA = "a" * 40
BRANCH = "automation/wpa-watch-47495830409-1"
PR = 810
BASE = "main"
PATHS = sorted(REQUIRED)


def run(path, rid, conclusion="success", status="completed", attempt=1, **other):
    result = {
        "path": path, "id": rid, "run_attempt": attempt,
        "event": "pull_request", "head_sha": SHA, "head_branch": BRANCH,
        "status": status, "conclusion": conclusion,
        "pull_requests": [{"number": PR,
                           "head": {"sha": SHA, "ref": BRANCH},
                           "base": {"ref": BASE}}],
    }
    result.update(other)
    return result


def rows(conclusion="success"):
    return [run(path, index+1, conclusion) for index, path in enumerate(PATHS)]


def verdict(items):
    return classify([{"workflow_runs": items}], SHA, BRANCH, PR, BASE)


class NativeGateTests(unittest.TestCase):
    def test_exact_eight_completed_required_workflows(self):
        self.assertEqual(len(REQUIRED), 8)
        self.assertEqual(verdict(rows()), "success")

    def test_eight_unapproved_workflows(self):
        self.assertEqual(verdict(rows("action_required")), "approval_required")

    def test_manual_dispatch_pass_cannot_replace_blocked_native_runs(self):
        dispatched = [dict(item, event="workflow_dispatch", id=item["id"]+100) for item in rows()]
        self.assertEqual(verdict(rows("action_required")+dispatched), "approval_required")
        self.assertEqual(verdict(dispatched), "pending")

    def test_missing_queued_wrong_commit_or_pr_never_passes(self):
        complete = rows()
        self.assertEqual(verdict(complete[:-1]), "pending")
        for changes in (
            {"status": "queued", "conclusion": None},
            {"status": "in_progress", "conclusion": None},
            {"head_sha": "b"*40},
            {"head_branch": "automation/other-1-1"},
            {"pull_requests": []},
            {"pull_requests": [{"number": 811, "head": {"sha": SHA, "ref": BRANCH},
                                "base": {"ref": BASE}}]},
            {"pull_requests": [{"number": PR, "head": {"sha": SHA, "ref": BRANCH},
                                "base": {"ref": "other"}}]},
        ):
            with self.subTest(changes=changes):
                self.assertEqual(verdict(complete[:-1]+[dict(complete[-1], **changes)]), "pending")

    def test_failures_cannot_be_treated_as_approval_or_success(self):
        complete = rows()
        for conclusion in ("failure", "cancelled", "timed_out", "startup_failure", "skipped", "neutral", "stale", None):
            with self.subTest(conclusion=conclusion):
                self.assertEqual(verdict(complete[:-1]+[dict(complete[-1], conclusion=conclusion)]), "failed")
        self.assertEqual(verdict([dict(complete[0], conclusion="failure")]+rows("action_required")[1:]), "failed")

    def test_newest_native_run_and_rerun_attempt_wins(self):
        complete = rows()
        last = complete[-1]
        self.assertEqual(verdict(complete+[dict(last, id=100, conclusion="action_required")]), "approval_required")
        self.assertEqual(verdict(complete+[dict(last, run_attempt=2, conclusion="failure")]), "failed")
        self.assertEqual(verdict(complete+[dict(last, run_attempt=2, conclusion="success"),
                                           dict(last, run_attempt=1, conclusion="failure")]), "success")
        self.assertEqual(verdict(complete[:-1]+[dict(last, id=100, conclusion="success"),
                                               dict(last, id=99, conclusion="failure")]), "success")

    def test_future_additional_native_failure_is_not_ignored(self):
        self.assertEqual(verdict(rows()+[run(".github/workflows/new-required.yml", 100, "failure")]), "failed")
        self.assertEqual(verdict(rows()+[run(".github/workflows/new-required.yml", 100, "action_required")]), "approval_required")

    def test_paginated_api_response_preserves_coverage(self):
        complete = rows()
        self.assertEqual(classify([{"workflow_runs": complete[:4]}, {"workflow_runs": complete[4:]}],
                                  SHA, BRANCH, PR, BASE), "success")

    def test_invalid_api_or_scope_fails_closed(self):
        for value in ({}, [], [{}], [{"workflow_runs": None}],
                      [{"workflow_runs": [dict(rows()[0], run_attempt=None)]}]):
            with self.subTest(value=value):
                with self.assertRaises(ValueError):
                    classify(value, SHA, BRANCH, PR, BASE)
        for sha, branch, pr, base in (("notsha", BRANCH, PR, BASE),
                                      (SHA, "untrusted", PR, BASE),
                                      (SHA, BRANCH, 0, BASE),
                                      (SHA, BRANCH, PR, "other")):
            with self.assertRaises(ValueError):
                classify([{"workflow_runs": rows()}], sha, branch, pr, base)


class PublisherHoldTests(unittest.TestCase):
    def exercise(self, items, api_error=False):
        source = (ROOT / "scripts/publish_protected_main.sh").read_text(encoding="utf-8")
        functions = source[source.index("wait_for_native_watch_checks() {"):source.index("wait_for_merge_ref() {")]
        loop = source[source.index("for cycle in 1 2; do"):]
        with tempfile.TemporaryDirectory() as temp:
            fixture = Path(temp) / "runs.json"
            summary = Path(temp) / "summary.md"
            fixture.write_text(json.dumps([{"workflow_runs": items}]), encoding="utf-8")
            env = {**os.environ, "HEAD": SHA, "BRANCH": BRANCH, "FIXTURE": str(fixture),
                   "API_ERROR": "1" if api_error else "0", "GITHUB_STEP_SUMMARY": str(summary)}
            harness = '''set -euo pipefail
GITHUB_REPOSITORY=fixture/repo
PUBLISH_NATIVE_WATCH_GATE=1
PUBLISH_REQUIRE_HUMAN_GATE=1
branch="$BRANCH"
head_sha="$HEAD"
pr_number=810
base_branch=main
check_timeout=1
sleep() { /bin/sleep 0.1; }
gh() {
  if [[ "$1" == api && "$2" == --method && "$3" == GET ]]; then
    if [[ "$API_ERROR" == 1 ]]; then return 1; fi
    cat "$FIXTURE"; return 0
  fi
  echo "UNEXPECTED WRITE OR DISPATCH" >&2
  return 99
}
run_required_head_checks() { echo "UNEXPECTED SUBSTITUTE DISPATCH" >&2; return 99; }
wait_for_required_head_checks() { echo "REQUIRED_HEAD_CHECKS"; }
validate_merge_commit() { echo "STRICT_MERGE_TREE"; }
''' + functions + "\n" + loop
            result = subprocess.run(["bash","-c",harness], cwd=ROOT, env=env,
                                    text=True, capture_output=True, timeout=10)
            content = summary.read_text(encoding="utf-8") if summary.exists() else ""
            return result, content

    def test_unapproved_native_workflows_stop_before_dispatch_validation_or_merge(self):
        result, summary = self.exercise(rows("action_required"))
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("HUMAN_GATE_HOLD", result.stdout)
        self.assertIn("Approve workflows to run", summary)
        self.assertIn(SHA, summary)
        for marker in ("REQUIRED_HEAD_CHECKS", "STRICT_MERGE_TREE", "UNEXPECTED"):
            self.assertNotIn(marker, result.stdout+result.stderr)

    def test_missing_native_workflow_times_out_to_hold(self):
        result, summary = self.exercise(rows()[:-1])
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("HUMAN_GATE_HOLD", summary)
        self.assertNotIn("STRICT_MERGE_TREE", result.stdout)

    def test_failed_or_unavailable_api_blocks_publisher(self):
        for items, api_error in ((rows("failure"), False), (rows(), True)):
            with self.subTest(api_error=api_error):
                result, summary = self.exercise(items, api_error)
                self.assertNotEqual(result.returncode, 0)
                self.assertNotIn("STRICT_MERGE_TREE", result.stdout)
                self.assertNotIn("UNEXPECTED", result.stdout+result.stderr)

    def test_native_pass_retains_required_head_and_merge_tree_and_human_gate(self):
        result, summary = self.exercise(rows())
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("REQUIRED_HEAD_CHECKS", result.stdout)
        self.assertIn("STRICT_MERGE_TREE", result.stdout)
        self.assertIn("No automatic merge was attempted", result.stdout)
        self.assertNotIn("UNEXPECTED", result.stdout+result.stderr)
        self.assertEqual(summary, "")


if __name__ == "__main__":
    unittest.main()
