#!/usr/bin/env bash

source "$(dirname "$0")/../lib/common.sh"

for vm in "${VM_LIST[@]}"; do
    info "Stopping $vm..."

    VBoxManage controlvm "$vm" acpipowerbutton || true
done

success "Shutdown signal sent to all VMs."