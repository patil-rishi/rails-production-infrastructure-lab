#!/usr/bin/env bash

source "$(dirname "$0")/../lib/common.sh"

for vm in "${VM_LIST[@]}"; do
    info "Cloning $vm..."

    VBoxManage clonevm "$VM_TEMPLATE" \
        --name "$vm" \
        --basefolder "$VM_BASE_DIR" \
        --register \
        --mode all

    VBoxManage modifyvm "$vm" \
        --cpus "${CPU[$vm]}" \
        --memory "${RAM[$vm]}"

    success "$vm created"
done