#!/bin/zsh

# Script to add a specific line and a blank line to 'proc*.adoc' files
# that do not contain a certain phrase.
#
# Usage: ./add_proc_content_type_with_blank.sh <directory_path>
#
# This script will:
# 1. Take a directory path as an argument.
# 2. Find all regular files matching the pattern "proc*.adoc" within that directory
#    (and its subdirectories).
# 3. Check if each matching file DOES NOT contain the string "_mod-docs-content-type".
# 4. If the string is not found, it will add two lines at the very beginning of that file:
#    a) ":_mod-docs-content-type: PROCEDURE"
#    b) A blank line after the inserted content.

# --- Configuration ---
SEARCH_DIR="$1"
FILE_PATTERN="proc*.adoc"
SEARCH_PHRASE="_mod-docs-content-type"

# The line to add, followed by a literal newline character (\n).
# This will create the blank line after the inserted content.
# Using printf to ensure the newline is correctly passed to sed's 'r' command.
CONTENT_TO_PREPEND=":_mod-docs-content-type: PROCEDURE\n"

# --- Input Validation ---
if [[ -z "$SEARCH_DIR" ]]; then
  echo "Error: No directory provided."
  echo "Usage: ./add_proc_content_type_with_blank.sh <directory_path>"
  exit 1
fi

if [[ ! -d "$SEARCH_DIR" ]]; then
  echo "Error: Directory '$SEARCH_DIR' does not exist or is not a directory."
  exit 1
fi

# --- Main Logic ---
echo "Searching for files matching '$FILE_PATTERN' in '$SEARCH_DIR' that do NOT contain '$SEARCH_PHRASE'..."
echo "---------------------------------------------------------------------"

# Find files matching the pattern recursively
# `find "$SEARCH_DIR" -type f -name "$FILE_PATTERN"` finds regular files matching the pattern.
# `while IFS= read -r file; do ... done` reads each filename safely, even with spaces.
find "$SEARCH_DIR" -type f -name "$FILE_PATTERN" | while IFS= read -r file; do
  # Check if the file does NOT contain the search phrase
  # `grep -q` runs quietly (no output) and sets exit status.
  if ! grep -q "$SEARCH_PHRASE" "$file"; then
    echo "Adding line and blank line to: $file"
    # Use printf to output the content to prepend, then pipe it to sed.
    # `sed -i '' '1r /dev/stdin'` reads from stdin and inserts at line 1.
    printf "$CONTENT_TO_PREPEND" | sed -i '' '1r /dev/stdin' "$file"
  fi
done

echo "---------------------------------------------------------------------"
echo "Script finished."

