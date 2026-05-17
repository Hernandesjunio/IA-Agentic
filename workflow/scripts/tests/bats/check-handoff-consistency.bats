#!/usr/bin/env bats
load '../test_helper.bash'

@test "H1: handoff fails when workflow-state not pass" {
  run bash "$SCRIPTS_DIR/check-handoff-consistency.sh" "$FIXTURES_DIR/handoff-bad-state"
  assert_fail "$status"
}

@test "H2: handoff passes when memory and workflow-state align" {
  run bash "$SCRIPTS_DIR/check-handoff-consistency.sh" "$FIXTURES_DIR/handoff-ok"
  assert_ok "$status"
  [[ "$output" == *"OK"* ]]
}
