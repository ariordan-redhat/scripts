#!/bin/zsh
#
# This script opens master.adoc in the vim editor for all titles in the AAP docset
#
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# ./edit-all-aap-titles.sh
#
# List all directories that contain master.adoc files (ie title directories) in a temporary file
#
find /Users/ariordan/repos/aap-docs/downstream/titles -name "master.adoc" | sed  's/.master.adoc//' > tmp-titles.docx
#
#
while read line; do 
  current_dir=$line
  ls -t $current_dir/build/tmp/en-US/html-single/index.html | grep No
done < tmp-titles.docx
#
# clean up temporary file
## rm tmp-titles.docx
