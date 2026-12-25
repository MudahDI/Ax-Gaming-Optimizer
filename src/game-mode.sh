#!/system/bin/sh
MODDIR="${0%/*}"
STATE_DIR="$MODDIR/data/game-mode"
valid_package() {
  case "$1" in ""|*[!A-Za-z0-9._]*) return 1 ;; *.*) return 0 ;; *) return 1 ;; esac
}
query_modes() { cmd game list-modes "$1" 2>&1; }
parse_current() { printf '%s\n' "$1" | sed -n 's/.*current mode: \([^,]*\),.*/\1/p' | head -n 1; }
parse_available() { printf '%s\n' "$1" | sed -n 's/.*available game modes: \[\(.*\)\].*/\1/p' | head -n 1 | tr -d ' '; }
inspect() {
  output="$(query_modes "$1")"; rc=$?
  printf '%s\n' "$output"
  [ "$rc" -eq 0 ] || return 1
  current="$(parse_current "$output")"; available="$(parse_available "$output")"
  [ -n "$current" ] && [ -n "$available" ]
}
apply_performance() {
  pkg="$1"
  inspect "$pkg" || { echo "ERROR: GameManager tidak mengenali game ini atau perintah tidak didukung."; return 1; }
  case ",$available," in *,performance,*) ;; *) echo "UNSUPPORTED: game tidak menyediakan mode performance. Tidak ada perubahan."; return 2 ;; esac
  mkdir -p "$STATE_DIR" || return 1
  state="$STATE_DIR/$pkg"
  if [ ! -f "$state" ]; then printf '%s\n' "$current" > "$state" || return 1; fi
  if [ "$current" = "performance" ]; then echo "OK: mode performance sudah aktif."; return 0; fi
  result="$(cmd game mode performance "$pkg" 2>&1)"; rc=$?
  printf '%s\n' "$result"
  verify="$(query_modes "$pkg")"; now="$(parse_current "$verify")"
  if [ "$rc" -eq 0 ] && [ "$now" = "performance" ]; then echo "OK: mode performance aktif dan mode awal tersimpan."; return 0; fi
  echo "ERROR: mode performance gagal diverifikasi; mencoba pemulihan."
  old="$(cat "$state" 2>/dev/null)"
  case "$old" in standard|performance|battery|custom) cmd game mode "$old" "$pkg" >/dev/null 2>&1 ;; esac
  rm -f "$state"
  return 1
}
restore_mode() {
  pkg="$1"; state="$STATE_DIR/$pkg"
  [ -f "$state" ] || { echo "NO STATE: tidak ada mode awal tersimpan untuk game ini."; return 1; }
  old="$(cat "$state" 2>/dev/null)"
  case "$old" in standard|performance|battery|custom) ;; *) echo "ERROR: data pemulihan tidak valid."; return 1 ;; esac
  result="$(cmd game mode "$old" "$pkg" 2>&1)"; rc=$?
  printf '%s\n' "$result"
  verify="$(query_modes "$pkg")"; now="$(parse_current "$verify")"
  if [ "$rc" -eq 0 ] && [ "$now" = "$old" ]; then rm -f "$state"; echo "OK: mode awal ($old) dipulihkan."; return 0; fi
  echo "ERROR: pemulihan belum terverifikasi. Data pemulihan tetap disimpan."
  return 1
}
[ "$#" -ge 2 ] || { echo "Usage: $0 {inspect|performance|restore} package.name"; exit 2; }
action="$1"; pkg="$2"
valid_package "$pkg" || { echo "ERROR: nama package tidak valid."; exit 2; }
case "$action" in inspect) inspect "$pkg" ;; performance) apply_performance "$pkg" ;; restore) restore_mode "$pkg" ;; *) echo "Usage: $0 {inspect|performance|restore} package.name"; exit 2 ;; esac
