#!/bin/bash
#
# This script lists xrefs in a guide
#
# To operate this script, run the following command from a /titles/guide directory in your AAP docs repo:
# find-xrefs.sh
#
# The atree command lists all modules and assemblies in a guide.
# Refer to https://github.com/redhat-documentation/tools/tree/master/atree
#
if [[ -e ./atree-output.docx ]]; then rm ./atree-output.docx; fi
if [[ -e ./xref-list.csv ]]; then rm ./xref-list.csv; fi
python /Users/ariordan/repos/tools/atree/atree -b master.adoc > atree-output.docx
#
# list xrefs in the guide
# 
while read line; do 
  grep -nHo xref.*\] $line >> xref-list.csv
done < atree-output.docx
#
# Tidy up the paths to make the list of xrefs more readable
#
sed -r -i.bak s/^.*downstream//g xref-list.csv
#
# clean up temporary files
## rm tmp.docx
## rm atree-output.docx
## rm used-modules.docx
## rm all-modules.docx
rm *.bak
