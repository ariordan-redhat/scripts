#!/bin/bash
#
# This script searches all docinfo.xml files in a repo and changes OldVersion to NewVersion
#
# To operate this script, run the following command from the /downstream directory in the AAP repo:
# change-a-word.sh OldVersion NewVersion
#
# List all docinfo.xml files that contain OldVersion in a temporary file
find . -name "*docinfo.xml" | xargs grep -l "$1" > tmp.docx
#
# Run a sed substutition to change the word from OldVersion to NewVersion
#
while read line; do 
  sed -r -i '' s/$1/$2/g $line
  echo "$line includes $1"
done < tmp.docx
#
# Delete temporary file
rm tmp.docx
