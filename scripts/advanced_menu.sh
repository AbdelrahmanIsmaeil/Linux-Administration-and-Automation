#!/bin/bash

WORKDIR="${1:-.}"
cd "$WORKDIR" || { echo "Directory not found"; exit 1; }

create_file() {
    read -r -p "Enter filename: " file

    if [ -z "$file" ]; then
        echo "Filename cannot be empty"
    elif [ -e "$file" ] || [ -L "$file" ]; then
        echo "File already exists"
    elif touch -- "$file"; then
        echo "File created successfully"
    else
        echo "Failed to create file"
    fi
}

create_directory() {
    read -r -p "Enter directory name: " dir

    if [ -z "$dir" ]; then
        echo "Name cannot be empty"
    elif [ -e "$dir" ]; then
        echo "Path already exists"
    elif mkdir -- "$dir"; then
        echo "Directory created successfully"
    else
        echo "Failed to create directory"
    fi
}

search_file() {
    read -r -p "Enter filename: " file

    if [ -z "$file" ]; then
        echo "Filename cannot be empty"
    elif ! find . -type f -name "$file"; then
        echo "Search failed"
    fi
}

file_information() {
    read -r -p "Enter filename: " file

    if [ -f "$file" ] && [ -r "$file" ]; then
        ls -lh -- "$file"
        wc -l < "$file"
    else
        echo "File missing or not readable"
    fi
}

backup_file() {
    read -r -p "Enter filename: " file
    dest="backup/${file##*/}"

    if [ ! -f "$file" ] || [ ! -r "$file" ]; then
        echo "File missing or not readable"
    elif ! mkdir -p backup; then
        echo "Cannot create backup directory"
    elif [ -e "$dest" ] || [ -L "$dest" ]; then
        echo "Backup already exists; skipped"
    elif cp -- "$file" "$dest"; then
        echo "Backup created successfully"
    else
        echo "Backup failed"
    fi
}

while true; do
    echo ""
    echo "===== File Management System ====="
    echo "1. Create file"
    echo "2. Create directory"
    echo "3. Search for file"
    echo "4. Display file information"
    echo "5. Backup file"
    echo "6. Exit"

    read -r -p "Choose an option: " choice || break

    case "$choice" in
        1) create_file ;;
        2) create_directory ;;
        3) search_file ;;
        4) file_information ;;
        5) backup_file ;;
        6) break ;;
        *) echo "Invalid option" ;;
    esac
done

echo "Goodbye"
exit 0
