#!/usr/bin/env bash
# Table-level operations

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/utils.sh"

table_exists() { [ -f "$DB/$1.data" ]; }

list_tables() {
  echo "Tables:"
  shopt -s nullglob
  local files=("$DB"/*.data)
  if [ ${#files[@]} -eq 0 ]; then echo "  (no tables)"; return; fi
  for f in "${files[@]}"; do basename "${f%.data}"; done
}

create_table() {
  read -rp "Table name: " tbl
  if ! valid_name "$tbl"; then echo "Invalid name."; return; fi
  if table_exists "$tbl"; then echo "Table exists."; return; fi
  read -rp "Number of columns: " n
  if ! [[ "$n" =~ ^[1-9][0-9]*$ ]]; then echo "Invalid number."; return; fi
  meta=""
  pk_count=0
  for ((i=1;i<=n;i++)); do
    read -rp "Column #$i name: " cname
    if ! valid_name "$cname"; then i=$((i-1)); continue; fi
    read -rp "Column type (int/string): " ctype
    [[ "$ctype" != "int" && "$ctype" != "string" ]] && i=$((i-1)) && continue
    read -rp "Is this column primary key? (yes/no): " ispk
    if [[ "$ispk" == "yes" ]]; then pk_flag=PK; pk_count=$((pk_count+1)); else pk_flag=""; fi
    meta+="${cname}:${ctype}:${pk_flag},"
  done
  [ "$pk_count" -gt 1 ] && echo "Only one primary key allowed." && return
  echo "${meta%,}" > "$DB/$tbl.meta"
  touch "$DB/$tbl.data"
  echo "Table '$tbl' created."
}

read_schema() {
  IFS=',' read -ra cols <<< "$(cat "$DB/$1.meta")"
  SCHEMA_COLS=(); SCHEMA_TYPES=(); SCHEMA_PK_IDX=-1
  for idx in "${!cols[@]}"; do
    IFS=':' read -r cname ctype cpk <<< "${cols[$idx]}"
    SCHEMA_COLS+=("$cname")
    SCHEMA_TYPES+=("$ctype")
    [[ "$cpk" == "PK" ]] && SCHEMA_PK_IDX=$idx
  done
}

insert_into_table() {
  read -rp "Table name to insert into: " tbl
  table_exists "$tbl" || { echo "No such table."; return; }
  read_schema "$tbl"
  values=()
  for i in "${!SCHEMA_COLS[@]}"; do
    while true; do
      read -rp "Value for ${SCHEMA_COLS[$i]}: " v
      validate_value "$v" "${SCHEMA_TYPES[$i]}" || continue
      values+=("$v"); break
    done
  done
  IFS='|'; echo "${values[*]}" >> "$DB/$tbl.data"; unset IFS
  echo "Inserted."
}
