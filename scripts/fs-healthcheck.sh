#!/bin/bash

set -uo pipefail

export LC_ALL=C
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

CPU_LIMIT=${CPU_LIMIT:-85}
RAM_LIMIT=${RAM_LIMIT:-85}
DISK_LIMIT=${DISK_LIMIT:-80}
ALERTS=0

check() {
    local NAME="$1"
    local VALUE="$2"
    local LIMIT="$3"

    if [ "$VALUE" -ge "$LIMIT" ]; then
        echo "[ALERTE] $NAME : ${VALUE}% - seuil ${LIMIT}%"
        ALERTS=$((ALERTS+1))
    else
        echo "[OK] $NAME : ${VALUE}% - seuil ${LIMIT}%"
    fi
}

echo "===== FS ENTERPRISE ====="
echo "RAPPORT DE SUPERVISION"
echo "SERVEUR : $(hostname -f)"
echo "DATE : $(date '+%F %T')"

echo
echo "===== RESSOURCES SYSTEME ====="

CPU=$(mpstat 1 1 | awk '/^Average:.*all/ {printf "%.0f",100-$NF}')
RAM=$(free | awk '/^Mem:/ {printf "%.0f",100*($2-$7)/$2}')

if [[ "$CPU" =~ ^[0-9]+$ ]]; then
    check "CPU" "$CPU" "$CPU_LIMIT"
else
    echo "[ALERTE] Mesure CPU indisponible"
    ALERTS=$((ALERTS+1))
fi

if [[ "$RAM" =~ ^[0-9]+$ ]]; then
    check "RAM" "$RAM" "$RAM_LIMIT"
else
    ALERTS=$((ALERTS+1))
fi

echo
echo "===== STOCKAGES ====="

for M in / /srv/fs-storage /srv/fs-lvm; do
    if ! mountpoint -q "$M"; then
        echo "[ALERTE] $M non monte"
        ALERTS=$((ALERTS+1))
        continue
    fi

    USED=$(df -P "$M" | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

    if [[ "$USED" =~ ^[0-9]+$ ]]; then
        check "DISQUE $M" "$USED" "$DISK_LIMIT"
    else
        echo "[ALERTE] Mesure disque indisponible"
        ALERTS=$((ALERTS+1))
    fi
done

echo
echo "===== SERVICES CRITIQUES ====="

for S in ssh apache2 kea-dhcp4-server named nftables cron; do
    if systemctl is-active --quiet "$S"; then
        echo "[OK] $S : active"
    else
        echo "[ALERTE] $S : non actif"
        ALERTS=$((ALERTS+1))
    fi
done

echo
echo "===== BILAN ====="
echo "Nombre d'alertes : $ALERTS"

if [ "$ALERTS" -eq 0 ]; then
    echo "ETAT GLOBAL : NORMAL"
    exit 0
else
    echo "ETAT GLOBAL : ALERTE"
    exit 1
fi
