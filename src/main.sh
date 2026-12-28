#!/usr/bin/env bash
cd -- "$(dirname -- "$0")/.." || exit 1
books=("Clean Code" "The Hobbit" "Wings of Fire" "The Alchemist"
       "Data Structures in C" "Computer Networks" "Database Systems"
       "Operating System Concepts" "Java Programming" "Python Basics")

list_books() {
    echo "Available books"
    for i in "${!books[@]}"; do
        id=$((101 + i))
        echo "$id  ${books[i]}"
    done
}

echo "LIBRARY BOOK CHECKER"
while true; do
    echo "1 List available   5 Exit"
    read -rp "Choice: " choice || break
    case $choice in
        1) list_books ;;
        5) break ;;
        *) echo "Choose 1 or 5." ;;
    esac
done
