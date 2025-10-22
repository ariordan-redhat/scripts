#!/bin/bash
#
# This script searches all .adoc files in a repo and changes OldWord to NewWord
#
# To operate this script, run the following command from the /downstream directory in the AAP repo:
# change-a-word.sh OldWord NewWord
#
# List all .adoc files that contain OldWord in a temporary file
find . -name "con*.adoc" | xargs grep -L "mod-docs-content-type" > tmp.docx
#
# Run a sed substutition to change the word from OldWord to NewWord
#
while read line; do 
  sed -i '' '1i\
:_mod-docs-content-type: CONCEPT
' "$line"
#  sed -r -i '' /aap.common.making.open.source.more.inclusive.adoc/d $line
  echo "$line includes module"
done < tmp.docx
#
# Delete temporary file
# rm tmp.docx
