#!/bin/bash
#
# This script lists title names and directories for the docs in the aap-docs repo, separated by a semicolon.
#
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# ./list-downstream-directories-titles.sh
#
# List all directories that contain docinfo.xml files (ie title directories) in a temporary file
#
# find /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles -name "docinfo.xml" | sed  's/.docinfo.xml//' > tmp.docx
find ~+ -name "docinfo.xml" | sed  's/.docinfo.xml//' > tmp.docx
#
# Print the current directory and current title to stdout
while read line; do 
  current_dir=$line
  current_title=$(grep '<title' $current_dir/docinfo.xml| sed -e 's/^\<title\>\(.*\)\<\/title\>/\1/')
  separator=";"
  echo "$current_dir $separator $current_title" | sed -e 's/.*downstream/downstream/g'
done < tmp.docx
#
# clean up temporary file
rm tmp.docx
