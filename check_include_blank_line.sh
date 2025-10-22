#!/bin/zsh

# Script to list files that do not have a blank line after every "include::" line.
#
# Usage: ./check_include_blank_line.sh <directory_path>
#
# This script will:
# 1. Take a directory path as an argument.
# 2. Find all regular files within that directory (and its subdirectories).
# 3. For each file, it checks if a line containing "include::" is immediately
#    followed by a non-blank line.
# 4. If such a pattern is found, the filename is printed.

# --- Configuration ---
SEARCH_DIR="$1"
SEARCH_PHRASE="include::" # The phrase to look for on a line

# --- Input Validation ---
if [[ -z "$SEARCH_DIR" ]]; then
  echo "Error: No directory provided."
  echo "Usage: ./check_include_blank_line.sh <directory_path>"
  exit 1
fi

if [[ ! -d "$SEARCH_DIR" ]]; then
  echo "Error: Directory '$SEARCH_DIR' does not exist or is not a directory."
  exit 1
fi

# --- Main Logic ---
echo "Searching for files in '$SEARCH_DIR' where 'include::' is NOT followed by a blank line..."
echo "---------------------------------------------------------------------"

# Find all regular files recursively
# `find "$SEARCH_DIR" -type f` ensures we only process files, not directories.
# `while IFS= read -r file; do ... done` safely reads each filename, even those with spaces.
find "$SEARCH_DIR" -type f | while IFS= read -r file; do
  local prev_line_was_include=false # Flag to remember if the previous line contained "include::"
  local problem_found_in_file=false # Flag to mark if a problem is found in the current file

  # Read the file line by line
  # The `< "$file"` redirects the content of the current file to this inner while loop.
  while IFS= read -r line; do
    # Trim leading/trailing whitespace from the current line for blank check
    local trimmed_line=$(echo "$line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')

    # If the previous line had "include::"
    if "$prev_line_was_include"; then
      # Check if the current line is NOT blank (i.e., it has content after trimming)
      if [[ -n "$trimmed_line" ]]; then
        echo "$file"
        problem_found_in_file=true
        break # Found a problem, no need to check the rest of this file
      fi
      # Reset the flag after checking the line following "include::"
      prev_line_was_include=false
    fi

    # Check if the current line contains "include::"
    if [[ "$line" == *"$SEARCH_PHRASE"* ]]; then
      prev_line_was_include=true
    else
      # If the current line doesn't contain "include::", reset the flag
      # This is important so we only check the line *immediately* after "include::"
      prev_line_was_include=false
    fi

  done < "$file" # End of inner while loop, redirecting file content

  # If a problem was found and printed, ensure we don't continue processing
  # the rest of the outer loop for this file (though `break` handles most of it).
  if "$problem_found_in_file"; then
    continue # Go to the next file in the outer loop
  fi

done # End of outer while loop

echo "---------------------------------------------------------------------"
echo "Script finished."

