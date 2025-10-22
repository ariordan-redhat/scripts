#!/bin/bash
#
# This script finds AWS files in the aap-docs repo and renames the files: aap-azure to azure
#
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# rename-azure.sh
#
# List all AWS files
find . -name "*azure*.adoc" > tmp.docx
#
# Run a sed substutition to  generate the new filename without aap-
#
while read -r line; do 
  newname=$(echo $line | sed 's/aap-azure/azure/g')
  mv $line $newname
done < tmp.docx
#
# Clean up temporary files
rm tmp.docx
