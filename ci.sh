set -e
for test in tests/*.sh; do
  [ -e "$test" ] || continue
  sh "$test"
done
