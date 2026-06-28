#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

source "$PROJECT_ROOT/inventory/lab.env"

info() {
    echo -e "\033[1;34m[INFO]\033[0m $*"
}

success() {
    echo -e "\033[1;32m[SUCCESS]\033[0m $*"
}

error() {
    echo -e "\033[1;31m[ERROR]\033[0m $*"
}

die() {
    error "$*"
    exit 1
}