#!/system/bin/sh
SKIPUNZIP=0

ui_print "*************************************************************"
ui_print "  RedMagic 10S Pro (NX789J) WebUI Debloater v8.2.0           "
ui_print "  224 Curated Targets + Why/Why-Not + All Apps & Services    "
ui_print "*************************************************************"

MODEL=$(getprop ro.product.model)
SDK=$(getprop ro.build.version.sdk)
ui_print "- Detected Device: $MODEL (SDK $SDK)"
ui_print "- Setting up persistent config directory & WebUI..."

mkdir -p /data/adb/rm10spro_debloat
if [ ! -f /data/adb/rm10spro_debloat/config.sh ]; then
  cp -f "$MODPATH/default_config.sh" /data/adb/rm10spro_debloat/config.sh
fi

set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
set_perm "$MODPATH/default_config.sh" 0 0 0644
set_perm /data/adb/rm10spro_debloat/config.sh 0 0 0644

ui_print "- Done! Reboot, then tap 'Open' in KernelSU Manager for WebUI."
