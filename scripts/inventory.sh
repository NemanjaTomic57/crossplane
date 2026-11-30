#!/bin/bash -eu

inventory="$(dirname "$0")/../ansible/inventory.yaml"

cp "$inventory.template" "$inventory"

octets=""
for i in {1..6}; do
  ip=$(sudo virsh domifaddr "rocky10-k3s-${i}" | awk '$3 == "ipv4" {print $4}')

  if [[ -z "$ip" ]]; then
    echo "error: no ipv4 address found for rocky10-k3s-${i}" >&2
    exit 1
  fi

  octet="${ip%/*}"
  octet="${octet##*.}"

  sed -i "s/<IP_ADDRESS_VM_${i}>/${octet}/g" "$inventory"
done
