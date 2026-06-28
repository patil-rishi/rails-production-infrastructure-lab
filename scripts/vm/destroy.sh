#!/usr/bin/env bash

source "$(dirname "$0")/../lib/common.sh"

read -rp "This will permanently delete all cloned VMs. Continue? (yes/no): " confirm

[[ "$confirm" == "yes" ]] || exit 0

for vm in "${VM_LIST[@]}"; do

    info "Destroying $vm..."

    VBoxManage unregistervm "$vm" --delete || true

done

success "All cloned VMs deleted."