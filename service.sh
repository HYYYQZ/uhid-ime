#!/system/bin/sh
MODDIR=${0%/*}
input=/proc/bus/input/devices
watch=/dev/input
last=

report() {
    /system/bin/log -t UHID-IME "$*"
}

sync_ime() {
    state=$(awk -f "$MODDIR/detect.awk" "$input") || return 1
    [ "$state" != "$last" ] || return 0
    target=$(awk -v key="$state" -F= '$1 == key {sub(/\r$/, "", $2); print $2; exit}' "$MODDIR/config.conf")
    case "$target" in
        [a-zA-Z]*/*) ;;
        *) report "Invalid config for $state"; return 1 ;;
    esac
    current=$(settings --user current get secure default_input_method) || return 1
    if [ "$current" != "$target" ]; then
        ime list -s | grep -Fxq "$target" || {
            report "IME unavailable or disabled: $target"
            return 1
        }
        ime set "$target" >/dev/null || return 1
        [ "$(settings --user current get secure default_input_method)" = "$target" ] || return 1
    fi
    last=$state
    report "$state $target"
}

while [ "$(getprop sys.boot_completed)" != 1 ]; do sleep 2; done
while [ -d "$MODDIR" ]; do
    {
        echo initial
        inotifyd - "$watch:nd"
    } | while read -r event; do
        sleep 0.4
        sync_ime || { sleep 2; sync_ime; }
    done
    # Retry if the watcher exits or the input directory is recreated.
    sleep 3
done
