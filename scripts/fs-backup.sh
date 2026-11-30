#!/bin/bash

set -Eeuo pipefail
umask 077

PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

SOURCE=/srv/fs-storage/tp17-data
BACKUP=/srv/fs-lvm/backups/automatique
MODE=${1:-manuel}
DATE=$(date +%Y%m%d-%H%M%S)
TEMP=""

journal() {
    printf '[%s] [%s] %s\n' "$(date '+%F %T')" "$MODE" "$*"
}

finish() {
    RC=$?
    if [ "$RC" -ne 0 ]; then
        journal "ERREUR : sauvegarde interrompue (code $RC)"
    fi
}

trap finish EXIT

exec 9>/run/lock/fs-backup.lock

if ! flock -n 9; then
    journal "ERREUR : sauvegarde deja en cours"
    exit 1
fi

journal "DEBUT DE LA SAUVEGARDE"

mountpoint -q /srv/fs-storage || {
    journal "ERREUR : stockage source non monte"
    exit 1
}

mountpoint -q /srv/fs-lvm || {
    journal "ERREUR : stockage destination non monte"
    exit 1
}

test -d "$SOURCE"

install -d -m 700 "$BACKUP"

TEMP=$(mktemp -d "$BACKUP/.temp-XXXXXXXX")
DEST="$BACKUP/backup-$DATE"

test ! -e "$DEST"

install -d -m 700 "$TEMP/data"

rsync -aHAX "$SOURCE/" "$TEMP/data/"

(
cd "$SOURCE"
find . -type f -print0 | sort -z | xargs -0 -r sha256sum
) > "$TEMP/SHA256SUMS"

test -s "$TEMP/SHA256SUMS"

(
cd "$TEMP/data"
sha256sum -c ../SHA256SUMS
)

mv -T "$TEMP" "$DEST"

journal "Destination : $DEST"
journal "INTEGRITE SHA256 : OK"
journal "SAUVEGARDE REUSSIE"
