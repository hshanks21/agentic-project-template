#!/usr/bin/env bash
# The one command that decides whether work is done. Agents, humans and CI all run this.
# Fill in the commands for your stack. Leave one empty to skip it.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1

LINT_CMD=""    # e.g. "npm run lint"      or "ruff check ."
TYPES_CMD=""   # e.g. "npx tsc --noEmit"  or "mypy ."
TEST_CMD=""    # e.g. "npm test"          or "pytest -q"

ran=0
failed=0

run() {
  local name="$1" cmd="$2"
  if [ -z "$cmd" ]; then
    echo "SKIP  $name (not configured)"
    return
  fi
  ran=$((ran + 1))
  echo "RUN   $name: $cmd"
  if bash -c "$cmd"; then
    echo "PASS  $name"
  else
    echo "FAIL  $name"
    failed=$((failed + 1))
  fi
}

run lint "$LINT_CMD"
run types "$TYPES_CMD"
run tests "$TEST_CMD"

# An unconfigured project must not look like a passing one.
if [ "$ran" -eq 0 ]; then
  echo "No checks configured. Edit scripts/check.sh." >&2
  exit 1
fi
if [ "$failed" -gt 0 ]; then
  echo "$failed of $ran checks failed." >&2
  exit 1
fi
echo "All $ran configured checks passed."
