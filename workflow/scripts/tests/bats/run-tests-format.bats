#!/usr/bin/env bats
load '../test_helper.bash'

@test "T1: run-tests without dotnet and without override fails" {
  run bash "$SCRIPTS_DIR/run-tests.sh" "$FIXTURES_DIR/run-tests-no-dotnet"
  assert_fail "$status"
}

@test "T2: run-tests with VALIDATION_TEST_COMMAND succeeds" {
  export VALIDATION_TEST_COMMAND="exit 0"
  run bash "$SCRIPTS_DIR/run-tests.sh" "$FIXTURES_DIR/run-tests-no-dotnet"
  unset VALIDATION_TEST_COMMAND
  assert_ok "$status"
}

@test "F1: check-format without dotnet and without override fails" {
  run bash "$SCRIPTS_DIR/check-format.sh" "$FIXTURES_DIR/run-tests-no-dotnet"
  assert_fail "$status"
}

@test "F2: check-format with VALIDATION_FORMAT_COMMAND succeeds" {
  export VALIDATION_FORMAT_COMMAND="exit 0"
  run bash "$SCRIPTS_DIR/check-format.sh" "$FIXTURES_DIR/run-tests-no-dotnet"
  unset VALIDATION_FORMAT_COMMAND
  assert_ok "$status"
}
