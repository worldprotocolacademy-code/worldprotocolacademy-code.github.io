"""Exercise the actual publisher gate functions with an isolated fake GitHub API."""
import json
import os
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / 'scripts/publish_protected_main.sh'
HEAD = 'a' * 40
NAMES = ('Validate public site', 'Validate translator system', 'publication-guard')


def checked(name, conclusion='success', app=15368, head=HEAD):
    return {'name': name, 'status': 'completed', 'conclusion': conclusion,
            'app': {'id': app}, 'head_sha': head, 'started_at': '2026-11-29T00:00:00Z'}


class ProtectedPublisherTests(unittest.TestCase):
    def setUp(self):
        self.source = SCRIPT.read_text(encoding='utf-8')

    def run_checks(self, rows):
        functions = self.source[self.source.index('run_required_head_checks() {'):self.source.index('wait_for_merge_ref() {')]
        with tempfile.TemporaryDirectory() as temp:
            fixture = Path(temp) / 'checks.json'
            fixture.write_text(json.dumps({'check_runs': rows}), encoding='utf-8')
            harness = '''set -euo pipefail
GITHUB_REPOSITORY=fixture/repo
check_timeout=1
sleep() { /bin/sleep 0.1; }
gh() {
  if [[ "$1" == workflow ]]; then printf 'DISPATCH %s\\n' "$3"; return 0; fi
  if [[ "$1" == api ]]; then cat "$FIXTURE"; return 0; fi
  echo 'UNEXPECTED NETWORK ACTION' >&2; return 99
}
''' + functions + '\nrun_required_head_checks fixture-ref\nwait_for_required_head_checks "$HEAD"\n'
            return subprocess.run(['bash', '-c', harness], env={**os.environ, 'HEAD': HEAD, 'FIXTURE': str(fixture)},
                                  text=True, capture_output=True, timeout=10)

    def test_three_native_checks_required(self):
        result = self.run_checks([checked(name) for name in NAMES])
        self.assertEqual(result.returncode, 0, result.stderr)
        for workflow in ('site-quality.yml', 'translator-quality.yml', 'wpa-publication-canonical-guard.yml'):
            self.assertIn('DISPATCH ' + workflow, result.stdout)
        self.assertIn('Head checks passed', result.stdout)

    def test_failed_guard_blocks(self):
        result = self.run_checks([checked(NAMES[0]), checked(NAMES[1]), checked(NAMES[2], 'failure')])
        self.assertNotEqual(result.returncode, 0)
        self.assertNotIn('Head checks passed', result.stdout)

    def test_absent_or_untrusted_guard_blocks(self):
        for extra in ([], [checked(NAMES[2], app=1)], [checked(NAMES[2], head='b' * 40)]):
            result = self.run_checks([checked(NAMES[0]), checked(NAMES[1])] + extra)
            self.assertNotEqual(result.returncode, 0)
            self.assertNotIn('Head checks passed', result.stdout)

    def test_human_gate_never_calls_merge(self):
        loop = self.source[self.source.index('for cycle in 1 2; do'):]
        harness = '''set -euo pipefail
branch=fixture
head_sha=fixture
pr_number=123
PUBLISH_REQUIRE_HUMAN_GATE=1
run_required_head_checks() { echo DISPATCHED; }
wait_for_required_head_checks() { echo CHECKED; }
validate_merge_commit() { echo VALIDATED; }
gh() { echo UNEXPECTED_MERGE >&2; return 99; }
''' + loop
        result = subprocess.run(['bash', '-c', harness], text=True, capture_output=True, timeout=5)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn('VALIDATED', result.stdout)
        self.assertIn('No automatic merge was attempted', result.stdout)
        self.assertNotIn('UNEXPECTED_MERGE', result.stdout + result.stderr)

    def test_no_synthetic_statuses(self):
        self.assertNotIn('create_completed_check', self.source)
        self.assertIn('beautifulsoup4==4.14.3', self.source)
        self.assertIn('python scripts/wpa_publication_guard.py --strict', self.source)
        self.assertIn('if bash -euo pipefail -s --', self.source)


if __name__ == '__main__':
    unittest.main()
