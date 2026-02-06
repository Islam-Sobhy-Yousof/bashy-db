#!/usr/bin/env bash
# Database level operations

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/utils.sh"

list_databases() {
  echo "Databases:"
  if [ -d "$DATA_DIR" ] && [ "$(ls -A "$DATA_DIR")" ]; then
    ls -1 "$DATA_DIR"
  else
    echo "  (no databases)"
  fi
}

create_database() {
  read -rp "Database name: " db
  if ! valid_name "$db"; then
    echo "Invalid name. Use only letters, numbers, underscore or hyphen."; return
  fi
  if [ -d "$DATA_DIR/$db" ]; then
    echo "Database already exists."; return
  fi
  mkdir -p "$DATA_DIR/$db"
  echo "Database '$db' created."
}

drop_database() {
  read -rp "Database name to drop: " db
  if [ ! -d "$DATA_DIR/$db" ]; then echo "No such database."; return; fi
  read -rp "Are you sure? This will delete all tables in '$db' (yes/no): " ans
  if [[ "$ans" == "yes" ]]; then rm -rf "$DATA_DIR/$db"; echo "Dropped '$db'."; else echo "Aborted."; fi
}

connect_database() {
  read -rp "Database to connect: " db
  if [ ! -d "$DATA_DIR/$db" ]; then echo "No such database."; return 1; fi
  DB="$DATA_DIR/$db"
  export DB
  echo "Connected to '$db'."
  return 0
}
