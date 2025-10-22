#!/bin/bash
#
# This script opens master.adoc in the vim editor for all titles in the AAP docset
#
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# ./edit-all-aap-titles.sh
#
# List all directories that contain master.adoc files (ie title directories) in a temporary file
#
find /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles -name "master.adoc" | sed  's/.master.adoc//' > tmp-titles.docx
#
# Build all docs with ccutil
## while read line; do 
##   current_dir=$line
##   pushd $current_dir
##   echo "### Editing  $current_dir/master.adoc ###"
##   vim master.adoc
##   vim docinfo.xml
##   popd
## done < tmp-titles.docx
# clean up temporary file
# rm tmp-titles.docx
