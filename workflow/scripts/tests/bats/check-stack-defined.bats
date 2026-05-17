#!/usr/bin/env bats
load '../test_helper.bash'

@test "S1: missing stack.md fails" {
  run bash -c "\"$SCRIPTS_DIR/check-stack-defined.sh\" \"$FIXTURES_DIR/stack-missing\" 2>&1"
  assert_fail "$status"
  [[ "$output" == *"Missing"* ]]
}

@test "S2: stack without defined fails" {
  run bash "$SCRIPTS_DIR/check-stack-defined.sh" "$FIXTURES_DIR/stack-not-defined"
  assert_fail "$status"
}

@test "S3: stack defined passes" {
  run bash "$SCRIPTS_DIR/check-stack-defined.sh" "$FIXTURES_DIR/stack-ok"
  assert_ok "$status"
  [[ "$output" == *"OK"* ]]
}
