#!/bin/bash
#
# This script searches all Azure files in the aap-docs repo and changes aap-azure to azure
#
# To operate this script, run the following command from the /stories directory in your AAP docs repo:
# fix-azure.sh
#
# List all Azure files
find . -name "*azure*.adoc" > tmp.docx
#
# Run a sed substutition to eliminate the aap- instances
#
while read line; do 
  sed -r -i.bak s/aap-azure/azure/g $line
  echo "$line includes aap-azure"
done < tmp.docx
#
# Clean up temporary files
rm tmp.docx
rm *.bak
