SKIPMOUNT=true
old=/data/adb/modules/uhid_ime/config.conf
if [ -f "$old" ]; then
  cp "$old" "$MODPATH/config.conf" || abort "Cannot preserve config.conf"
fi
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/service.sh" 0 0 0755
