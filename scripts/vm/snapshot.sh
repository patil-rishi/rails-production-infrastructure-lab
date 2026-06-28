#!/usr/bin/env bash

source "$(dirname "$0")/../lib/common.sh"

SNAPSHOT_NAME="${1:-initial}"

for vm in "${VM_LIST[@]}"; do

    info "Taking snapshot of $vm..."

    VBoxManage snapshot "$vm" take "$SNAPSHOT_NAME"

done

success "Snapshot '$SNAPSHOT_NAME' created."