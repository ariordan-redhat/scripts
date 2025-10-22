#!/bin/bash
#
# This script edits all master.adoc files in the downstream directory
#
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# ./vim-all-master.sh
#
# List all directories that contain master.adoc files (ie title directories)
#
find /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles -name "master.adoc" | sed  's/.master.adoc//' > tmp.docx
#
# Build all docs with asciidoctor
#
while read line; do 
  current_dir=$line
  pushd $current_dir
  echo "### editing master.adoc in $current_dir ###"
  vim master.adoc </dev/tty
  popd
done < tmp.docx
#
# clean up temporary file
#
#rm tmp.docx
