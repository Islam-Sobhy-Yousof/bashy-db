#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
LIB_DIR="$PROJECT_ROOT/lib"

source "$LIB_DIR/utils.sh"
source "$LIB_DIR/db_ops.sh"
source "$LIB_DIR/table_ops.sh"
source "$LIB_DIR/core.sh"

main_menu
