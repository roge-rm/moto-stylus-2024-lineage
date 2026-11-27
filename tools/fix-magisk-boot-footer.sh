#!/bin/sh
# Rebuild the AVB hash footer on a Magisk-patched boot image.
# Magisk 31.1 shrinks the image and rewrites the footer size but keeps the old
# hash descriptor, so Moto's bootloader rejects it ("Preflash validation failed").
# Usage: fix-magisk-boot-footer.sh ORIGINAL_BOOT PATCHED_BOOT OUT
set -eu
AV=${AVBTOOL:?set AVBTOOL to the path of avbtool.py from AOSP external/avb}
orig=$1 patched=$2 out=$3
info=$(python3 "$AV" info_image --image "$orig")
size=$(stat -c %s "$orig")
salt=$(printf '%s\n' "$info" | sed -n 's/^ *Salt: *//p' | head -1)
set --
while IFS= read -r p; do set -- "$@" --prop "$p"; done <<PROPS
$(printf '%s\n' "$info" | sed -n "s/^ *Prop: \(.*\) -> '\(.*\)'$/\1:\2/p")
PROPS
cp "$patched" "$out"
python3 "$AV" erase_footer --image "$out"
python3 "$AV" add_hash_footer --image "$out" --partition_size "$size" \
  --partition_name boot --salt "$salt" "$@"
python3 "$AV" info_image --image "$out" | sed -n '1,5p'
