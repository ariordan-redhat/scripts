#!/bin/bash

# Script Name: add_blank_line_after_include.sh
# Description: Finds .adoc files in the current directory and adds a blank line
#              after lines containing "include::" if one doesn't already exist.
# Usage:       Save this script, make it executable (chmod +x script_name.sh),
#              and run it in the directory containing your .adoc files.

echo "Starting script to add blank lines after 'include::' directives in .adoc files..."
echo "---------------------------------------------------------------------------------"

# Check if awk is available on the system
if ! command -v awk &> /dev/null
then
    echo "Error: 'awk' command not found."
    echo "Please ensure 'awk' is installed and available in your system's PATH."
    exit 1
fi

# Find all .adoc files in the current directory (non-recursive)
# -maxdepth 1 ensures only files in the current directory are processed, not subdirectories.
find . -maxdepth 1 -type f -name "*.adoc" | while IFS= read -r file; do
    echo "Processing file: $file"
    
    # Use awk for intelligent line insertion:
    # BEGIN: Initializes a flag 'prev_line_was_include' to 0. This flag tracks
    #        if the immediately preceding line contained "include::".
    #
    # Main Block { ... }: This block is executed for every line in the input file.
    #   - `if (prev_line_was_include == 1 && $0 !~ /^[[:space:]]*$/)`:
    #     This condition checks two things:
    #     1. `prev_line_was_include == 1`: Was the previous line an "include::" line?
    #     2. `$0 !~ /^[[:space:]]*$/`: Is the current line NOT blank (i.e., it contains
    #        at least one non-whitespace character)?
    #     If both are true, it means an "include::" line was just processed, and the
    #     current line is not a blank line. In this case, we need to insert a blank line.
    #     `print ""`: Prints an empty string, which results in a blank line.
    #
    #   - `print $0`: Always prints the current line from the input file.
    #
    #   - `if ($0 ~ /include::/)`: Checks if the current line contains "include::".
    #     If it does, set `prev_line_was_include` to 1 for the next iteration.
    #   - `else`: If the current line does not contain "include::", reset the flag to 0.
    #
    # Output Redirection:
    #   - The output of the awk command is redirected to a temporary file (`.tmp`).
    #   - `&& mv "${file}.tmp" "$file"`: If the awk command is successful (indicated by `&&`),
    #     the temporary file replaces the original file, effectively performing an in-place edit.
    awk '
    BEGIN {
        prev_line_was_include = 0
    }
    {
        # If the previous line was an "include::" and the current line is not blank,
        # insert a blank line before printing the current line.
        if (prev_line_was_include == 1 && $0 !~ /^[[:space:]]*$/) {
            print ""
        }
        
        # Always print the current line
        print $0
        
        # Update the flag for the next iteration
        if ($0 ~ /include::/) {
            prev_line_was_include = 1
        } else {
            prev_line_was_include = 0
        }
    }' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
    
    # Check if the file was successfully updated
    if [ $? -eq 0 ]; then
        echo "  -> Successfully updated '$file'"
    else
        echo "  -> Failed to update '$file'"
    fi
done

echo "---------------------------------------------------------------------------------"
echo "Script finished processing all .adoc files in the current directory."

