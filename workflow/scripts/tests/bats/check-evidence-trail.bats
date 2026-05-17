#!/usr/bin/env bats
load '../test_helper.bash'

@test "E1: missing evidence directory fails" {
  run bash "$SCRIPTS_DIR/check-evidence-trail.sh" "$FIXTURES_DIR/evidence-no-dir"
  assert_fail "$status"
}

@test "E2: empty evidence directory fails" {
  run bash "$SCRIPTS_DIR/check-evidence-trail.sh" "$FIXTURES_DIR/evidence-empty-dir"
  assert_fail "$status"
}

@test "E3: minimal populated evidence passes" {
  run bash "$SCRIPTS_DIR/check-evidence-trail.sh" "$FIXTURES_DIR/evidence-minimal"
  assert_ok "$status"
}

@test "E4: command report with non-numeric Exit fails" {
  run bash "$SCRIPTS_DIR/check-evidence-trail.sh" "$FIXTURES_DIR/evidence-command-bad-exit"
  assert_fail "$status"
}

@test "E8: evidence trail with empty Ref fails" {
  run bash "$SCRIPTS_DIR/check-evidence-trail.sh" "$FIXTURES_DIR/evidence-trail-bad-ref"
  assert_fail "$status"
}

@test "E9: review phase without validation report fails" {
  run bash "$SCRIPTS_DIR/check-evidence-trail.sh" "$FIXTURES_DIR/evidence-review-missing-report"
  assert_fail "$status"
}

@test "E10: review phase without populated scripts table fails" {
  run bash "$SCRIPTS_DIR/check-evidence-trail.sh" "$FIXTURES_DIR/evidence-review-empty-scripts"
  assert_fail "$status"
}

@test "E11: review phase with ambiguous Conclusão fails" {
  run bash "$SCRIPTS_DIR/check-evidence-trail.sh" "$FIXTURES_DIR/evidence-review-bad-conclusion"
  assert_fail "$status"
}

@test "E12/E13: review phase with valid Scripts and Conclusão passes" {
  run bash "$SCRIPTS_DIR/check-evidence-trail.sh" "$FIXTURES_DIR/evidence-review-ok"
  assert_ok "$status"
}

@test "E14: blocking open UQ without blocker evidence warns" {
  run bash -c "\"$SCRIPTS_DIR/check-evidence-trail.sh\" \"$FIXTURES_DIR/evidence-e14-uq-blocking-warn\" 2>&1"
  assert_ok "$status"
  [[ "$output" == *"WARN"* ]]
}

@test "E15: non-blocking open UQ does not warn" {
  run bash -c "\"$SCRIPTS_DIR/check-evidence-trail.sh\" \"$FIXTURES_DIR/evidence-e15-uq-nonblocking-ok\" 2>&1"
  assert_ok "$status"
  [[ "$output" != *"WARN"* ]]
}
