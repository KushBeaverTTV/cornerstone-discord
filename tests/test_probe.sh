#!/usr/bin/env bash
# Checks discord-probe.sh with and without a discord-ctl on PATH.
set -u
here=$(cd "$(dirname "$0")/.." && pwd)
probe="$here/discord-probe.sh"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fail=0

assert_eq() {
  if [[ $1 == "$2" ]]; then echo "ok   - $3"; else echo "FAIL - $3: got '$1', want '$2'"; fail=1; fi
}

# 1. Helper missing: PATH has no discord-ctl at all.
empty="$tmp/empty"; mkdir -p "$empty"
out=$(PATH="$empty:/usr/bin:/bin" /usr/bin/env -i PATH="$empty:/usr/bin:/bin" bash "$probe")
assert_eq "$out" '{"missing":true}' "missing helper reports missing"

# 2. Helper present: its output is passed through unchanged.
fake="$tmp/fake"; mkdir -p "$fake"
printf '#!/usr/bin/env bash\necho "{\\"open\\":1,\\"muted\\":true,\\"deafened\\":false}"\n' > "$fake/discord-ctl"
chmod +x "$fake/discord-ctl"
out=$(PATH="$fake:/usr/bin:/bin" bash "$probe")
assert_eq "$out" '{"open":1,"muted":true,"deafened":false}' "present helper output passes through"

exit $fail
