#!/bin/sh
set -eu
ROOT=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT HUP INT TERM
mkdir -p "$TMP/bin" "$TMP/plugin"
cp "$ROOT/src/game-mode.sh" "$TMP/plugin/game-mode.sh"
cat > "$TMP/bin/cmd" <<'MOCK'
#!/bin/sh
if [ "$1" = game ] && [ "$2" = list-modes ]; then
  pkg="$3"
  if [ "$pkg" = com.test.unsupported ]; then
    echo "$pkg current mode: standard, available game modes: [standard,battery]"
  else
    mode=$(cat "$MOCK_MODE_FILE" 2>/dev/null || echo standard)
    echo "$pkg current mode: $mode, available game modes: [standard,performance,battery]"
  fi
  exit 0
fi
if [ "$1" = game ] && [ "$2" = mode ]; then
  echo "$3" > "$MOCK_MODE_FILE"
  echo "mode set to $3"
  exit 0
fi
exit 1
MOCK
chmod +x "$TMP/bin/cmd"
export PATH="$TMP/bin:$PATH"
export MOCK_MODE_FILE="$TMP/current-mode"
sh "$TMP/plugin/game-mode.sh" inspect com.test.game | grep -q 'available game modes: \[standard,performance,battery\]'
sh "$TMP/plugin/game-mode.sh" performance com.test.game | grep -q 'mode performance aktif'
[ "$(cat "$MOCK_MODE_FILE")" = performance ]
sh "$TMP/plugin/game-mode.sh" restore com.test.game | grep -q 'mode awal (standard) dipulihkan'
[ "$(cat "$MOCK_MODE_FILE")" = standard ]
if sh "$TMP/plugin/game-mode.sh" performance com.test.unsupported > "$TMP/unsupported.log" 2>&1; then
  echo "FAIL: unsupported game unexpectedly accepted performance mode" >&2
  exit 1
fi
grep -q 'UNSUPPORTED' "$TMP/unsupported.log"
[ ! -f "$TMP/plugin/data/game-mode/com.test.unsupported" ]
if sh "$TMP/plugin/game-mode.sh" performance 'com.test;bad' > /dev/null 2>&1; then
  echo "FAIL: invalid package accepted" >&2
  exit 1
fi
echo "PASS: inspect, apply, verify, restore, unsupported rejection, package validation"
