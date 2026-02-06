#!/usr/bin/env bash
# Utility helpers

set -euo pipefail
IFS=$'\n\t'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
DATA_DIR="$PROJECT_ROOT/databases"
SEP='|'

mkdir -p "$DATA_DIR"

pause() { read -rp "Press Enter to continue..."; }

valid_name() {
  local name="$1"
  if [[ -z "$name" || "$name" =~ [^a-zA-Z0-9_\-] ]]; then
    return 1
  fi
  return 0
}

format_and_print() {
  local header="$1"; shift
  local rows=("$@")
  printf "%s\n" "$header" "${rows[@]}" | sed 's/|/\t/g' | column -t -s $'\t' || {
    printf "%s\n" "$header" "${rows[@]}"
  }
}

validate_value() {
  local val="$1"; local type="$2"
  if [[ "$type" == "int" ]]; then
    if [[ "$val" =~ ^-?[0-9]+$ ]]; then return 0; else return 1; fi
  else
    return 0
  fi
}
