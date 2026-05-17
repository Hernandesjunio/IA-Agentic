#!/usr/bin/env bats
load '../test_helper.bash'

@test "V1: validate-solution fails on first sub-check (stack)" {
  run bash "$SCRIPTS_DIR/validate-solution.sh" "$FIXTURES_DIR/stack-missing"
  assert_fail "$status"
}

@test "V2: validate-solution passes on pilot when integration enabled" {
  if [[ "${WORKFLOW_FULL_VALIDATION:-}" != "1" ]]; then
    skip "set WORKFLOW_FULL_VALIDATION=1 to run (requires dotnet, solution, full pilot .github)"
  fi
  run bash "$SCRIPTS_DIR/validate-solution.sh" "$PILOT_ROOT"
  assert_ok "$status"
}
