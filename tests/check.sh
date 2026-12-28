#!/usr/bin/env bash
# Each test run works in its own temporary checkout and leaves real loans alone.
set -euo pipefail
cd -- "$(dirname -- "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
mkdir "$tmp/src"
cp src/main.sh "$tmp/src/"
n=0
run() { log=$(printf '%s\n' "$@" | bash "$tmp/src/main.sh"); }
check() {
    ((++n))
    if [[ $log != *"$1"* ]]; then
        printf 'FAIL %02d. Expected "%s" in\n%s\n' "$n" "$1" "$log" >&2
        exit 1
    fi
    printf 'PASS %02d  %s\n' "$n" "$1"
}
run 1 5
check "Available: 10 of 10"
run 2 101 5
check "101  Clean Code - Available"
run 2 'tHe HoBbiT' 5
check "102  The Hobbit - Available"
run 2 999 5
check "Book not found."
run 2 '   ' 5
check "Enter a book ID or title."
run 9 5
check "Choose 1 to 5."
run 3 'Clean Code' 5
check "Issued: 101  Clean Code"
run 2 101 5
check "101  Clean Code - Issued"
run 3 101 5
check "Clean Code is already issued."
run 1 5
[[ $log != *"101  Clean Code"* ]]
check "Available: 9 of 10"
run 4 101 5
check "Returned: 101  Clean Code"
run 4 'cLEAN cODE' 5
check "Clean Code is already available."
run 2 101 5
check "101  Clean Code - Available"
for id in {101..110}; do run 3 "$id" 5; done
run 1 5
[[ $log != *"101  Clean Code"* && $log != *"110  Python Basics"* ]]
check "Available: 0 of 10"
for id in {101..110}; do run 4 "$id" 5; done
run 1 5
check "Available: 10 of 10"
run 5
check "Goodbye."
printf 'All %d checks passed.\n' "$n"
