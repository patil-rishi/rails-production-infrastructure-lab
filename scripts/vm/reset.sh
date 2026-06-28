#!/usr/bin/env bash

set -e

./scripts/vm/destroy.sh
./scripts/vm/clone.sh
./scripts/vm/start.sh