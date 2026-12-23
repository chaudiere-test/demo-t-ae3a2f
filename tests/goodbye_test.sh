#!/bin/sh
# Tests for goodbye.sh at the repo root.
set -e
root=$(cd "$(dirname "$0")/.." && pwd)

[ -f "$root/goodbye.sh" ] || { echo "FAIL: goodbye.sh missing"; exit 1; }
[ -x "$root/goodbye.sh" ] || { echo "FAIL: goodbye.sh not executable"; exit 1; }

actual=$("$root/goodbye.sh")
expected="Goodbye, Chaudiere!"
if [ "$actual" != "$expected" ]; then
  echo "FAIL: expected '$expected', got '$actual'"
  exit 1
fi

# Exactly one line of output, ending in a newline.
lines=$("$root/goodbye.sh" | wc -l | tr -d ' ')
[ "$lines" = "1" ] || { echo "FAIL: expected 1 line, got $lines"; exit 1; }

echo "PASS: goodbye.sh"
