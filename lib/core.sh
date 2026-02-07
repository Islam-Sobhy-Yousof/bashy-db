#!/usr/bin/env bash
# Core menus and flow

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/db_ops.sh"

source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/table_ops.sh"

main_menu() {
  while true; do
    echo "\n== Main Menu =="
    echo "1) Create Database"
    echo "2) List Databases"
    echo "3) Connect To Database"
    echo "4) Drop Database"
    echo "5) Exit"
    read -rp "Choose: " ch
    case $ch in
      1) create_database; pause;;
      2) list_databases; pause;;
      3) 
        if connect_database; then
          echo "Connected to database."
        fi
        pause;;
      4) drop_database; pause;;
      5) echo "Bye"; exit 0;;
      *) echo "Invalid choice.";;
    esac
  done
}


db_menu() {
  while true; do
    echo "\n-- Database Menu --"
    echo "1) Create Table"
    echo "2) List Tables"
    echo "3) Insert Into Table"
    echo "4) Disconnect"
    read -rp "Choose: " ch
    case $ch in
      1) create_table; pause;;
      2) list_tables; pause;;
      3) insert_into_table; pause;;
      4) break;;
      *) echo "Invalid choice.";;
    esac
  done
}