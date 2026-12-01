#!/system/bin/sh
# RedMagic 10S Pro Debloater v8.2.1
# Restore package and native init-daemon states captured before the module changed them.

CFGDIR="/data/adb/rm10spro_debloat"
STATE_DIR="$CFGDIR/original_state"
PKG_STATE="$STATE_DIR/packages.txt"
DAEMON_STATE="$STATE_DIR/daemons.txt"
LOGFILE="/data/local/tmp/rm10spro_debloat_uninstall.log"
RESTORE_BACKUP="/data/local/tmp/rm10spro_debloat_original_state"

echo "=== RM10SPro Debloater restore: $(date) ===" > "$LOGFILE"

if [ -f "$PKG_STATE" ]; then
  while IFS='|' read -r state pkg; do
    [ -n "$pkg" ] || continue
    case "$state" in
      E) pm enable "$pkg" >> "$LOGFILE" 2>&1 ;;
      D) pm disable-user --user 0 "$pkg" >> "$LOGFILE" 2>&1 ;;
    esac
  done < "$PKG_STATE"
else
  echo "[WARN] No original package snapshot found; no packages were force-enabled." >> "$LOGFILE"
fi

if [ -f "$DAEMON_STATE" ]; then
  while IFS='|' read -r svc state; do
    [ -n "$svc" ] || continue
    case "$state" in
      running) start "$svc" >> "$LOGFILE" 2>&1 ;;
      stopped) stop "$svc" >> "$LOGFILE" 2>&1 ;;
    esac
  done < "$DAEMON_STATE"
else
  echo "[WARN] No original daemon snapshot found; daemon states were not changed." >> "$LOGFILE"
fi

# Preserve the snapshot for manual recovery/audit if any package or daemon restore failed.
if [ -d "$STATE_DIR" ]; then
  rm -rf "$RESTORE_BACKUP"
  mkdir -p "$RESTORE_BACKUP"
  cp -R "$STATE_DIR/." "$RESTORE_BACKUP/" 2>> "$LOGFILE"
  echo "[INFO] Original-state snapshot preserved at $RESTORE_BACKUP" >> "$LOGFILE"
fi

rm -rf "$CFGDIR"
echo "=== Restore attempt complete; inspect $LOGFILE and preserved snapshot ===" >> "$LOGFILE"
