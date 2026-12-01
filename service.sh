#!/system/bin/sh
# RedMagic 10S Pro (NX789J) - Interactive WebUI Debloater (v8.2.1)
# Reads persistent config from /data/adb/rm10spro_debloat/config.sh (editable live in KernelSU WebUI)

MODDIR=${0%/*}
CFGDIR="/data/adb/rm10spro_debloat"
CFGFILE="$CFGDIR/config.sh"
LOGFILE="/data/local/tmp/rm10spro_debloat.log"

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 2
done
sleep 6

mkdir -p "$CFGDIR"
if [ ! -f "$CFGFILE" ]; then
  cp -f "$MODDIR/default_config.sh" "$CFGFILE"
  chmod 0644 "$CFGFILE"
fi

CUSTOM_DISABLED_PACKAGES=""
CUSTOM_DISABLED_DAEMONS=""
. "$CFGFILE"

echo "=== RM10SPro WebUI Debloat v8.2.0 [$ACTIVE_TEMPLATE] Run: $(date) ===" > "$LOGFILE"

INSTALLED_PKGS=$(pm list packages)
ENABLED_COUNT=0
DISABLED_COUNT=0
SKIPPED_COUNT=0

# Capture the pre-module state once, before applying any package or daemon changes.
# This snapshot is used by uninstall.sh to restore the state seen on first boot.
STATE_DIR="$CFGDIR/original_state"
PKG_STATE="$STATE_DIR/packages.txt"
DAEMON_STATE="$STATE_DIR/daemons.txt"
mkdir -p "$STATE_DIR"

if [ ! -f "$PKG_STATE" ]; then
  : > "$PKG_STATE"
  DISABLED_BEFORE=$(pm list packages -d --user 0 | sed 's/^package://')
  pm list packages --user 0 | sed 's/^package://' | while IFS= read -r pkg; do
    [ -n "$pkg" ] || continue
    if echo "$DISABLED_BEFORE" | grep -Fxq "$pkg"; then
      echo "D|$pkg"
    else
      echo "E|$pkg"
    fi
  done > "$PKG_STATE"
fi

if [ ! -f "$DAEMON_STATE" ]; then
  : > "$DAEMON_STATE"
  for svc in $DISABLED_DAEMONS $CUSTOM_DISABLED_DAEMONS; do
    state=$(getprop "init.svc.$svc")
    case "$state" in
      running|stopped) echo "$svc|$state" >> "$DAEMON_STATE" ;;
    esac
  done
fi

# 2. Disable configured curated + custom packages for User 0
for pkg in $DISABLED_PACKAGES $CUSTOM_DISABLED_PACKAGES; do
  if echo "$INSTALLED_PKGS" | grep -q "^package:$pkg$"; then
    pm disable-user --user 0 "$pkg" >> "$LOGFILE" 2>&1
    am force-stop "$pkg" >> "$LOGFILE" 2>&1
    echo "[PKG DISABLED] $pkg" >> "$LOGFILE"
    DISABLED_COUNT=$((DISABLED_COUNT + 1))
  else
    SKIPPED_COUNT=$((SKIPPED_COUNT + 1))
  fi
done

# 3. Stop configured curated + custom native daemons
for svc in $DISABLED_DAEMONS $CUSTOM_DISABLED_DAEMONS; do
  stop "$svc" >/dev/null 2>&1
  echo "[SVC STOPPED] $svc" >> "$LOGFILE"
done

echo "=== Summary: $DISABLED_COUNT disabled | $ENABLED_COUNT enabled/kept | $SKIPPED_COUNT not on ROM ===" >> "$LOGFILE"
