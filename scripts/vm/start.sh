#!/usr/bin/env bash

source "$(dirname "$0")/../lib/common.sh"

for vm in "${VM_LIST[@]}"; do
    info "Starting $vm..."

    VBoxManage startvm "$vm" --type headless

    success "$vm started"
done