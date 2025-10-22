#!/bin/bash
#
# This script searches all .adoc files in a repo and changes OldWord to NewWord
#
# List all .adoc files that contain Boilerplate in a temporary file
find . -name "master.adoc" | xargs grep -l "Boilerplate" > tmp.docx
#
# Run a sed substutition to change the Boilerplate offset
#
while read line; do 
  sed -r -i '' s/Boilerplate..leveloffset..1./Boilerplate}\[\]/g $line
  echo "$line includes $1"
done < tmp.docx
#
# Delete temporary file
rm tmp.docx
