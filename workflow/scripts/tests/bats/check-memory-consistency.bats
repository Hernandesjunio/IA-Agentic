#!/usr/bin/env bats
load '../test_helper.bash'

@test "M1: missing validation-history fails" {
  run bash "$SCRIPTS_DIR/check-memory-consistency.sh" "$FIXTURES_DIR/memory-m1-no-history"
  assert_fail "$status"
}

@test "M2: last self-consistency not pass fails" {
  run bash "$SCRIPTS_DIR/check-memory-consistency.sh" "$FIXTURES_DIR/memory-m2-last-fail"
  assert_fail "$status"
}

@test "M3: pass with minimal history only" {
  run bash "$SCRIPTS_DIR/check-memory-consistency.sh" "$FIXTURES_DIR/memory-pass-minimal"
  assert_ok "$status"
}

@test "M4: open UQ with empty Impacto exits 2" {
  run bash "$SCRIPTS_DIR/check-memory-consistency.sh" "$FIXTURES_DIR/memory-m4-uq-open-empty-impact"
  [[ "$status" -eq 2 ]]
}

@test "M5: open non-blocking UQ passes" {
  run bash "$SCRIPTS_DIR/check-memory-consistency.sh" "$FIXTURES_DIR/memory-m5-uq-nonblocking"
  assert_ok "$status"
}

@test "M6: open blocking UQ fails" {
  run bash "$SCRIPTS_DIR/check-memory-consistency.sh" "$FIXTURES_DIR/memory-m6-uq-blocking"
  assert_fail "$status"
}

@test "M7: open UQ with unknown Impacto fails" {
  run bash "$SCRIPTS_DIR/check-memory-consistency.sh" "$FIXTURES_DIR/memory-m7-uq-unknown-impact"
  [[ "$status" -eq 2 ]]
}

@test "M8: contradiction pendente fails" {
  run bash "$SCRIPTS_DIR/check-memory-consistency.sh" "$FIXTURES_DIR/memory-m8-contradiction-pendente"
  assert_fail "$status"
}

@test "M9: contradiction resolvido passes" {
  run bash "$SCRIPTS_DIR/check-memory-consistency.sh" "$FIXTURES_DIR/memory-m9-contradiction-resolvido"
  assert_ok "$status"
}
