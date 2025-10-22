#!/bin/bash
#
# This script searches all .adoc files in a repo and changes OldWord to NewWord
#
# To operate this script, run the following command from the /downstream directory in the AAP repo:
# change-a-word.sh OldWord NewWord
#
# List all .adoc files that contain OldWord in a temporary file
#
# Run a sed substutition to change the word from OldWord to NewWord
#
while read line; do 
  rm $line
done < /Users/ariordan/repos/aap-docs/downstream/titles/unused-modules-grepf.docx
#
# Delete temporary file
