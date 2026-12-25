#!/system/bin/sh
section() { printf '\n[%s]\n' "$1"; }
read_value() { [ -r "$1" ] && cat "$1" 2>/dev/null || printf 'unavailable'; }
section "DEVICE"
printf 'identity: '; id
printf 'manufacturer: %s\n' "$(getprop ro.product.manufacturer)"
printf 'model: %s\n' "$(getprop ro.product.model)"
printf 'device: %s\n' "$(getprop ro.product.device)"
soc="$(getprop ro.soc.model)"
[ -n "$soc" ] || soc="$(getprop ro.hardware)"
printf 'SoC: %s\n' "$soc"
printf 'Android: %s / API %s\n' "$(getprop ro.build.version.release)" "$(getprop ro.build.version.sdk)"
printf 'kernel: %s\n' "$(uname -r)"
printf 'uptime: %s\n' "$(read_value /proc/uptime)"
section "CPU"
printf 'online cores: %s\n' "$(read_value /sys/devices/system/cpu/online)"
for f in /sys/devices/system/cpu/cpufreq/policy*/scaling_governor /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor; do
  [ -r "$f" ] && printf '%s: %s\n' "$f" "$(cat "$f" 2>/dev/null)"
done
section "MEMORY"
awk '/MemTotal:|MemAvailable:/ {printf "%s %s %s\n",$1,$2,$3}' /proc/meminfo 2>/dev/null
section "GPU"
dumpsys SurfaceFlinger 2>/dev/null | grep -m 1 'GLES:'
section "DISPLAY"
printf 'peak refresh preference: %s\n' "$(settings get system peak_refresh_rate 2>/dev/null)"
printf 'minimum refresh preference: %s\n' "$(settings get system min_refresh_rate 2>/dev/null)"
printf 'display modes:\n'
dumpsys display 2>/dev/null | grep -E -m 12 'DisplayMode|supportedModes|mActiveMode|refreshRate='
section "GAME MANAGER"
if cmd game help >/dev/null 2>&1; then
  echo "cmd game: available"
  cmd game help 2>&1 | head -n 16
else
  echo "cmd game: unavailable"
fi
section "THERMAL (READ ONLY)"
dumpsys thermalservice 2>/dev/null | grep -E -m 12 'Thermal Status|Current Thermal|mStatus|Temperature'
section "BATTERY (READ ONLY)"
dumpsys battery 2>/dev/null | grep -E 'level:|status:|health:|temperature:|voltage:'
echo
echo "No system tuning was applied."
