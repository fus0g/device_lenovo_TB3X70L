#!/bin/bash
# Copy proprietary blobs listed in proprietary-files.txt from an unpacked stock /system into the vendor tree.
# usage: ./extract-files.sh /path/to/unpacked/stock/system
set -e
SRC="${1:?path to unpacked stock system}"
DEV="$(cd "$(dirname "$0")" && pwd)"
VND="$DEV/../../../vendor/lenovo/TB3X70L"
rm -rf "$VND/proprietary"; mkdir -p "$VND/proprietary"
: > "$VND/TB3X70L-vendor.mk"
echo "PRODUCT_COPY_FILES += \\" >> "$VND/TB3X70L-vendor.mk"
while read -r f; do
  [ -z "$f" ] && continue
  case "$f" in \#*) continue;; esac
  mkdir -p "$VND/proprietary/$(dirname "$f")"
  cp -a "$SRC/$f" "$VND/proprietary/$f"
  echo "    vendor/lenovo/TB3X70L/proprietary/$f:system/$f \\" >> "$VND/TB3X70L-vendor.mk"
done < "$DEV/proprietary-files.txt"
echo "" >> "$VND/TB3X70L-vendor.mk"
: > "$VND/BoardConfigVendor.mk"
