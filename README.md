# Library Book Checker

Sri Krishna Institute of Technology, Bengaluru<br>
Department of Computer Science & Engineering<br>
Project Management (with Git) · 1BCSL307A · Question 12

## Project description

This menu-driven Bash program keeps track of ten books, with one copy of each title. A search tells you whether a book is available or issued. Issuing a book removes it from the available list until someone returns it.

## Objectives

- Search a catalogue using an exact book ID or a complete title.
- Use an array, a loop and conditional statements to manage availability.
- Demonstrate Git commits, a feature branch, a merge and a release tag.

## Programming language and requirements

The program uses Bash 4 or later. On Windows, use Git Bash from Git for Windows. The supplied shell utilities are sufficient. No compilation, extra packages or database setup are needed.

## Run in Git Bash

Open the folder that contains this README, right-click and select **Open Git Bash here**. Run the following command.

```bash
bash src/main.sh
```

## Features and menu

| Option | Action | Example |
| --- | --- | --- |
| 1 | List available books and count them | A new copy starts with 10 books |
| 2 | Search by ID or full title | 101 or clean code |
| 3 | Issue an available book | 101 |
| 4 | Return an issued book | Clean Code |
| 5 | Exit | Loan records remain saved locally |

Titles ignore upper and lower case. Partial titles do not match. Invalid choices, empty queries, unknown books and duplicate transactions leave the catalogue unchanged.

## Catalogue

| ID | Title | ID | Title |
| --- | --- | --- | --- |
| 101 | Clean Code | 106 | Computer Networks |
| 102 | The Hobbit | 107 | Database Systems |
| 103 | Wings of Fire | 108 | Operating System Concepts |
| 104 | The Alchemist | 109 | Java Programming |
| 105 | Data Structures in C | 110 | Python Basics |

## Sample output

Enter each choice and query when prompted. This abbreviated example starts with all books available.

```text
Choice: 2
Book ID or title: 101
101  Clean Code - Available
Choice: 3
Book ID or title: Clean Code
Issued: 101  Clean Code
Choice: 2
Book ID or title: clean code
101  Clean Code - Issued
Choice: 4
Book ID or title: 101
Returned: 101  Clean Code
```

![A terminal session showing search, issue and return](screenshots/output.png)

## Local storage

Each issued ID has an empty folder under `.loans/`. For example, issuing Clean Code creates `.loans/101`, and returning it removes that folder. Git ignores this directory. Restarting the program preserves local loans. A fresh clone starts with ten available books. This is a single-user lab exercise.

## Tests

```bash
bash tests/check.sh
```

The tests run in an isolated temporary directory, leaving your own loans alone. See [test_cases.txt](test_cases.txt) for the 16 inputs and expected results.

## Git demonstration

These commands inspect the existing history without changing it.

```bash
git status
git branch -a
git log --oneline --graph --decorate --all
git tag
git show --stat v1.0
```

The first commit created the catalogue. The `feature-book-search` branch added search, issue and return. A fast-forward merge brought these changes into `main`. The tag `v1.0` marks the documented and tested version.

## Publish your local project to GitHub

1. Create a new empty GitHub repository called `Library-Book-Checker`. Leave README, .gitignore and license unselected.
2. Copy the new repository's HTTPS address.
3. In the original project ZIP's extracted folder, run `bash publish.sh` in Git Bash. Review the destination and type `YES` to push both branches and the tag.
4. Sign in through Git's browser prompt if requested. The script prints the verified repository URL for the report.

For a manual push to an empty repository with no remote configured, replace OWNER with the correct GitHub username.

```bash
git remote add origin https://github.com/OWNER/Library-Book-Checker.git
git push -u origin main feature-book-search
git push origin v1.0
```

## Developed by

| Roll number | Student name | USN |
| --- | --- | --- |
| 123 | SANJANA J | 1KT25CS123 |
| 091 | MONIKA C | 1KT25CS091 |
| 076 | MALAVIKA K M | 1KT25CS076 |
| 056 | KAVYA S | 1KT25CS056 |
