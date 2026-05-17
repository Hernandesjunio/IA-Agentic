#!/usr/bin/env bats
load '../test_helper.bash'

@test "C1: writes metrics report for minimal tree" {
  tmpdir="$(mktemp -d)"
  mkdir -p "$tmpdir/.github"
  run bash "$SCRIPTS_DIR/collect-workflow-metrics.sh" "$tmpdir"
  assert_ok "$status"
  [[ -f "$tmpdir/.github/metrics/workflow-metrics-report.md" ]]
  run grep -q 'Experimento A' "$tmpdir/.github/metrics/workflow-metrics-report.md"
  assert_ok "$status"
  rm -rf "$tmpdir"
}

@test "C2/C5: report contains Experimento B–E sections" {
  tmpdir="$(mktemp -d)"
  mkdir -p "$tmpdir/.github/memory"
  cp "$FIXTURES_DIR/memory-m6-uq-blocking/.github/memory/unresolved-questions.md" "$tmpdir/.github/memory/"
  run bash "$SCRIPTS_DIR/collect-workflow-metrics.sh" "$tmpdir"
  assert_ok "$status"
  run grep -q 'Experimento B' "$tmpdir/.github/metrics/workflow-metrics-report.md"
  assert_ok "$status"
  run grep -q 'Experimento E' "$tmpdir/.github/metrics/workflow-metrics-report.md"
  assert_ok "$status"
  rm -rf "$tmpdir"
}
