#!/bin/bash
#
# This script searches all .adoc files in a repo and changes OldWord to NewWord
#
# To operate this script, run the following command from the /downstream directory in the AAP repo:
# change-a-word.sh OldWord NewWord
#
# List all .adoc files that contain OldWord in a temporary file
find . -name "*.adoc" | xargs grep -l "$1" > tmp.docx
#
# Run a sed substutition to change the word from OldWord to NewWord
#
while read line; do 
  sed -r -i '' s/$1/$2/g $line
  echo "$line includes $1"
done < tmp.docx
#
# Delete temporary file
rm tmp.docx
