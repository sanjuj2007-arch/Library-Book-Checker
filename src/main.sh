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

find_book() {
    for i in "${!books[@]}"; do
        id=$((101 + i))
        title=${books[i]}
        [[ $1 == "$id" || ${1,,} == "${title,,}" ]] && return 0
    done
    return 1
}

echo "LIBRARY BOOK CHECKER"
while true; do
    echo "1 List available   2 Search   5 Exit"
    read -rp "Choice: " choice || break
    case $choice in
        1) list_books; continue ;;
        2) read -rp "Book ID or title: " query || break ;;
        5) break ;;
        *) echo "Choose 1, 2 or 5."; continue ;;
    esac
    if ! find_book "$query"; then
        echo "Book not found."
        continue
    fi
    echo "$id  $title - Available"
done
