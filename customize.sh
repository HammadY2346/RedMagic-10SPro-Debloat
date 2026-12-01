#!/system/bin/sh
SKIPUNZIP=0

ui_print "*************************************************************"
ui_print "  RedMagic 10S Pro (NX789J) WebUI Debloater v8.2.1           "
ui_print "  224 Curated Targets + Why/Why-Not + All Apps & Services    "
ui_print "*************************************************************"

MODEL=$(getprop ro.product.model)
DEVICE=$(getprop ro.product.device)
VENDOR_DEVICE=$(getprop ro.product.vendor.device)
PRODUCT_NAME=$(getprop ro.product.name)
SDK=$(getprop ro.build.version.sdk)
ui_print "- Detected Device: $MODEL / $DEVICE (SDK $SDK)"

# Require an explicit NX789J identity match before extracting or changing persistent data.
if [ "$MODEL" != "NX789J" ] && [ "$DEVICE" != "NX789J" ] && [ "$VENDOR_DEVICE" != "NX789J" ] && [ "$PRODUCT_NAME" != "NX789J" ]; then
  ui_print "! Unsupported device. This module is intended only for RedMagic 10S Pro (NX789J)."
  ui_print "! No persistent configuration has been created or changed."
  abort "! Installation cancelled."
fi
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
