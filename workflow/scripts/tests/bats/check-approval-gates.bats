#!/usr/bin/env bats
load '../test_helper.bash'

@test "G1: missing architect gate fails" {
  run bash "$SCRIPTS_DIR/check-approval-gates.sh" "$FIXTURES_DIR/gates-missing-arch"
  assert_fail "$status"
}

@test "G2: missing techlead gate fails" {
  run bash "$SCRIPTS_DIR/check-approval-gates.sh" "$FIXTURES_DIR/gates-missing-tech"
  assert_fail "$status"
}

@test "G3: gates not APPROVED fail" {
  run bash "$SCRIPTS_DIR/check-approval-gates.sh" "$FIXTURES_DIR/gates-pending"
  assert_fail "$status"
}

@test "G4: both gates APPROVED pass" {
  run bash "$SCRIPTS_DIR/check-approval-gates.sh" "$FIXTURES_DIR/gates-ok"
  assert_ok "$status"
  [[ "$output" == *"OK"* ]]
}
