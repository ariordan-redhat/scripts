#!/bin/bash
#
# This script builds all guides in the AAP docset
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# ./asciidoctor-all-guides.sh
#
# List all directories that contain master.adoc files (ie title directories)
find /Users/ariordan/repos/aap-docs/downstream/titles -name "master.adoc" | sed  's/.master.adoc//' > tmp.docx
#
# Build all docs with asciidoctor
while read line; do 
  current_dir=$line
  pushd $current_dir
  echo "### Asciidoctor $current_dir ###"
  asciidoctor -a toc=left -a numbered -a toclevels=4 master.adoc
  ls -l master.html
  open -a 'Google Chrome' master.html
  popd
done < tmp.docx
#
# clean up temporary file
rm tmp.docx
