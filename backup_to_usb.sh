#!/bin/bash
# Mirror system + home to the USB backup drive.
# Pass -n / --dry-run to preview what would be copied and deleted.
set -euo pipefail

DEST=/run/media/kao/Backup

# Without this, an unmounted drive means rsync writes into the root filesystem.
if ! mountpoint -q "$DEST"; then
    echo "Backup drive is not mounted at $DEST — aborting." >&2
    exit 1
fi

sudo rsync -aAXH --info=progress2,stats \
    --delete --delete-excluded \
    --exclude='/home/*/.cache' \
    --exclude='/home/*/.local/share/Steam' \
    --exclude='/home/*/.local/share/Trash' \
    "$@" \
    /home /etc /root /boot "$DEST"
