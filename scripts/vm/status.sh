#!/usr/bin/env bash

source "$(dirname "$0")/../lib/common.sh"

printf "\n%-10s %-15s %-8s %-8s\n" "VM" "STATE" "CPU" "RAM(MB)"
printf "%-10s %-15s %-8s %-8s\n" "----------" "---------------" "--------" "--------"

for vm in "${VM_LIST[@]}"; do

    state=$(VBoxManage showvminfo "$vm" --machinereadable \
        | grep '^VMState=' \
        | cut -d'"' -f2)

    printf "%-10s %-15s %-8s %-8s\n" \
        "$vm" \
        "$state" \
        "${CPU[$vm]}" \
        "${RAM[$vm]}"
done