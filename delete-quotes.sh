#!/bin/bash
#
# This script deletes "quotes," from lines preceding codeblocks
# Why? Because codeblocks preceded with a line containing "quotes" were interpreting *.yaml etc as bold.
#
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# delete-bash.sh
#
# List all stories.adoc files
find . -name "stories.adoc" > tmp.docx
# 
# The atree command lists all modules and assemblies in a guide.
# Refer to https://github.com/redhat-documentation/tools/tree/master/atree
#
# Sort the atree output and delete duplicate lines
if [[ -e ./atree-output.docx ]]; then rm ./atree-output.docx; fi
while read line; do 
  python /Users/ariordan/repos/tools/atree/atree -b $line >> atree-output.docx
done < tmp.docx
sed -i.bak '/Listing/d'  atree-output.docx
sort -u atree-output.docx -o atree-output.docx
#
while read line; do 
  sed -i.bak 's/quotes.attributes/attributes/' $line 
  # sed -i.bak '/source.bash/d' $line 
done < atree-output.docx

# clean up temporary files
rm tmp.docx
rm atree-output.docx
rm /Users/ariordan/repos/aap-docs/stories/*.bak
rm /Users/ariordan/repos/aap-docs/*/*/*.bak
rm /Users/ariordan/repos/aap-docs/titles/*.bak
rm /Users/ariordan/repos/aap-docs/aap-common/*.bak
