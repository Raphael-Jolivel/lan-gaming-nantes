#!/bin/bash
# À lancer UNE FOIS en root sur le nœud Proxmox qui accueillera les VM de test.
# Crée un modèle Debian 13 cloud-init (VMID 9000) utilisé par 00_creer_vms.yml.
# Usage : ./creer_modele_debian.sh [stockage]   (défaut : local-lvm)
set -euo pipefail

VMID=9000
NOM=tpl-debian13
STOCKAGE="${1:-local-lvm}"
IMAGE=debian-13-genericcloud-amd64.qcow2
URL="https://cloud.debian.org/images/cloud/trixie/latest/${IMAGE}"

if qm status "$VMID" >/dev/null 2>&1; then
  echo "La VM $VMID existe déjà, rien à faire."
  exit 0
fi

cd /var/lib/vz/template
[ -f "$IMAGE" ] || wget -q --show-progress "$URL"

qm create "$VMID" --name "$NOM" --memory 1024 --cores 1 \
  --net0 virtio,bridge=vmbr0 --scsihw virtio-scsi-single \
  --ostype l26 --agent enabled=1 --serial0 socket --vga serial0
qm importdisk "$VMID" "$IMAGE" "$STOCKAGE"
qm set "$VMID" --scsi0 "${STOCKAGE}:vm-${VMID}-disk-0" --boot order=scsi0
qm set "$VMID" --ide2 "${STOCKAGE}:cloudinit"
qm resize "$VMID" scsi0 8G
qm template "$VMID"

echo "Modèle $NOM (VMID $VMID) créé sur $STOCKAGE."
