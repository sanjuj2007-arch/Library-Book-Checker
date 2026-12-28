#!/usr/bin/env bash
cd -- "$(dirname -- "$0")/.." || exit 1
books=("Clean Code" "The Hobbit" "Wings of Fire" "The Alchemist"
       "Data Structures in C" "Computer Networks" "Database Systems"
       "Operating System Concepts" "Java Programming" "Python Basics")

find_book() {
    for i in "${!books[@]}"; do
        id=$((101 + i))
        title=${books[i]}
        [[ $1 == "$id" || ${1,,} == "${title,,}" ]] && return 0
    done
    return 1
}

list_books() {
    local count=0 i id
    echo "Available books"
    for i in "${!books[@]}"; do
        id=$((101 + i))
        [[ -d .loans/$id ]] && continue
        echo "$id  ${books[i]}"
        ((count++))
    done
    echo "Available: $count of ${#books[@]}"
}

mkdir -p .loans || exit 1
echo "LIBRARY BOOK CHECKER"
while true; do
    echo "1 List available   2 Search   3 Issue   4 Return   5 Exit"
    read -rp "Choice: " choice || break
    case $choice in
        1) list_books; continue ;;
        2|3|4) read -rp "Book ID or title: " query || break ;;
        5) echo "Goodbye."; break ;;
        *) echo "Choose 1 to 5."; continue ;;
    esac
    if [[ -z $query ]]; then
        echo "Enter a book ID or title."
        continue
    fi
    if ! find_book "$query"; then
        echo "Book not found."
        continue
    fi
    loan=".loans/$id"
    status=Available
    [[ -d $loan ]] && status=Issued
    case "$choice:$status" in
        2:*) echo "$id  $title - $status" ;;
        3:Issued) echo "$title is already issued." ;;
        4:Available) echo "$title is already available." ;;
        3:Available) mkdir "$loan" && echo "Issued: $id  $title" ;;
        4:Issued) rmdir "$loan" && echo "Returned: $id  $title" ;;
    esac
done
