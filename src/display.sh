#!/system/bin/sh
# Reversible refresh-rate preference. Does not touch kernel/sysfs nodes.
MODDIR=$(dirname "$0")
STATE="$MODDIR/.display_state"
get_peak() { settings get system peak_refresh_rate 2>/dev/null; }
get_min() { settings get system min_refresh_rate 2>/dev/null; }
restore_values() {
  OLD_P=$(sed -n '1p' "$STATE")
  OLD_M=$(sed -n '2p' "$STATE")
  if [ "$OLD_P" = "null" ] || [ -z "$OLD_P" ]; then settings delete system peak_refresh_rate; else settings put system peak_refresh_rate "$OLD_P"; fi
  if [ "$OLD_M" = "null" ] || [ -z "$OLD_M" ]; then settings delete system min_refresh_rate; else settings put system min_refresh_rate "$OLD_M"; fi
}
case "$1" in
  apply)
    if [ ! -f "$STATE" ]; then printf '%s\n%s\n' "$(get_peak)" "$(get_min)" > "$STATE"; fi
    settings put system peak_refresh_rate 120
    settings put system min_refresh_rate 120
    sleep 1
    P="$(get_peak)"; M="$(get_min)"
    case "$P:$M" in
      120:120|120.0:120.0) echo "OK: refresh preferences set to 120Hz. Display may still choose a lower mode." ;;
      *)
        echo "FAILED: setting rejected or overridden. Current peak=$P min=$M"
        restore_values
        rm -f "$STATE"
        exit 1
        ;;
    esac
    ;;
  restore)
    if [ ! -f "$STATE" ]; then echo "No saved state."; exit 1; fi
    restore_values
    rm -f "$STATE"
    echo "Original refresh settings restored."
    ;;
  status)
    echo "peak_refresh_rate=$(get_peak)"
    echo "min_refresh_rate=$(get_min)"
    [ -f "$STATE" ] && echo "saved_state=present" || echo "saved_state=absent"
    ;;
  *) echo "Usage: $0 {apply|restore|status}"; exit 2 ;;
esac
