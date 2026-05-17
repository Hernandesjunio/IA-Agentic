#!/usr/bin/env bats
load '../test_helper.bash'

@test "B1: missing bmad files fails" {
  run bash "$SCRIPTS_DIR/check-bmad-completeness.sh" "$FIXTURES_DIR/bmad-missing"
  assert_fail "$status"
}

@test "B2: empty bmad sections fail" {
  run bash "$SCRIPTS_DIR/check-bmad-completeness.sh" "$FIXTURES_DIR/bmad-empty"
  assert_fail "$status"
}

@test "B3: filled bmad passes" {
  run bash "$SCRIPTS_DIR/check-bmad-completeness.sh" "$FIXTURES_DIR/bmad-ok"
  assert_ok "$status"
  [[ "$output" == *"OK"* ]]
}
