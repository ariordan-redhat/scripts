#!/bin/bash
#
# This script lists assemblies and modules that aren't used in any titles.
#
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# find-unused-files.sh
# the unused files are listed in the unused-modules.docx file
#
# List all master.adoc files
find . -name "master.adoc" > tmp.docx
# 
# The atree command lists all modules and assemblies in a guide.
# Refer to https://github.com/redhat-documentation/tools/tree/master/atree
#
# Sort the atree output and delete duplicate lines
# rm atree-output.docx
if [[ -e ./atree-output.docx ]]; then rm ./atree-output.docx; fi
while read line; do 
  python /Users/ariordan/repos/tools/atree/atree -b $line >> atree-output.docx
done < tmp.docx
# sed -i.bak '/Listing/d'  atree-output.docx
sed -i.bak '/master.adoc/d'  atree-output.docx
sort -u atree-output.docx -o used-modules.docx
sed -i.bak 's/^.*downstream/downstream/'  used-modules.docx
sed -i.bak 's/adoc.*$/adoc/'  used-modules.docx
#
# Pipe a list of all modules and assemblies in the repo into a file
tree -fi /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/assemblies| grep adoc > all-modules.docx
tree -fi /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/modules| grep adoc >> all-modules.docx
tree -fi /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/aap-common| grep adoc >> all-modules.docx
sort -u  all-modules.docx -o all-modules.docx
sed -i.bak 's/^.*downstream/downstream/' all-modules.docx
sed -i.bak 's/adoc.*$/adoc/'  all-modules.docx
#
all_modules="all-modules.docx"
used_modules="used-modules.docx"
grep -Fxv -f "$used_modules" "$all_modules" > unused-modules-grepf.docx
# Save the files that appear in the full list but not in the used list (ie the unused modules/assemblies) into a file
# comm -13 used-modules.docx all-modules.docx > unused-modules.docx
# comm -23 "all-modules.docx" "used-modules.docx" > unused-modules.docx
# awk 'NR==FNR{a[$0];next} !($0 in a)' all-modules.docx used-modules.docx > unused-modules-awk.docx
# tree -fi $PWD | grep adoc
#
# clean up temporary files
## rm tmp.docx
## rm atree-output.docx
## rm used-modules.docx
## rm all-modules.docx
rm *.bak
