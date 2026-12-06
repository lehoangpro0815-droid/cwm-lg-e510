#!/system/bin/sh
set -e

IMG="${1:-/data/local/tmp/recovery.img}"
FI="${2:-/data/local/tmp/flash_image}"

chmod 755 "$FI"
"$FI" recovery "$IMG"
sync
echo "Recovery flashed successfully. Rebooting into recovery..."
reboot recovery
