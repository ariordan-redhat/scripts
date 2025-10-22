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
# Build all docs with ccutil
while read line; do 
  current_dir=$line
  pushd $current_dir
  rm -r build/
  source ~/.zshrc
  echo "### Building  $current_dir/master.adoc ###"
  docker run  -v ${HOME}:/docs --workdir /docs/${PWD/${HOME}\/} quay.io/ivanhorvath/ccutil:amazing ccutil compile --lang=en-US --main-file master.adoc
  ls -l build/tmp/en-US/html-single/index.html
  [ ! -f build/tmp/en-US/html-single/index.html ] && echo "Build failed for $current_dir"
  open -a '/Applications/Brave Browser.app/Contents/MacOS/Brave Browser' build/tmp/en-US/html-single/index.html
  echo " "
  echo "zzzzzzzzzzzzzzzzzzzzzzzzzzzzz"
##   vim master.adoc
##   vim docinfo.xml
##   popd
done < tmp-titles.docx
#
while read line; do 
  current_dir=$line
  ls -t $current_dir/build/tmp/en-US/html-single/index.html
#
# clean up temporary file
## rm tmp-titles.docx
