#!/system/bin/sh
# blocks the pq binary with an empty file, then stops the service. nothing on /vendor is touched.

BIN="/vendor/bin/hw/vendor.mediatek.hardware.pq@2.2-service"
SVC="pq-2-2"
EMPTY="/data/local/tmp/.mtk_pq_block"

[ -e "$BIN" ] || exit 0

touch "$EMPTY" 2>/dev/null
if ! /system/bin/mount --bind "$EMPTY" "$BIN" 2>/dev/null; then
    /system/bin/mount --bind /dev/null "$BIN" 2>/dev/null
fi

/system/bin/stop "$SVC" 2>/dev/null
