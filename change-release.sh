#!/bin/bash
#
# This script searches the docinfo.xml files in a repo and updates the release.
#
# To operate this script, run the following command from the /downstream/titles directory in the AAP repo:
# change-a-word.sh OldWord NewWord
#
# List all .adoc files that contain OldWord in a temporary file
OldRelease="2.4"
NewRelease="2.5"
find . -name "docinfo.xml" | xargs grep -l $OldRelease > tmp.docx
#
# Run a sed substutition to change the word from OldWord to NewWord
#
while read line; do 
  sed -r -i '' "s|${OldRelease}|${NewRelease}|g" $line
done < tmp.docx
#
# Delete temporary file
rm tmp.docx
