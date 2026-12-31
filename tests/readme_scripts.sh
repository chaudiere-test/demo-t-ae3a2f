# Every script at the repo root must have a list item in README.md
# of the form: - `name.sh` ... one line description.
fail=0
for s in *.sh; do
  [ -e "$s" ] || continue
  if ! grep -E "^[-*] +\`$s\` " README.md >/dev/null; then
    echo "FAIL: README.md has no list item for $s"
    fail=1
  fi
done
# ci.sh line must say it runs tests/*.sh
if ! grep -E '^[-*] +`ci\.sh` .*tests/\*\.sh' README.md >/dev/null; then
  echo "FAIL: ci.sh list item must mention tests/*.sh"
  fail=1
fi
exit $fail
