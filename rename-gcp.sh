#!/bin/bash
#
# This script finds GCP files in the aap-docs repo and renames the files: aap-gcp to gcp
#
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# rename-gcp.sh
#
# List all GCP files
find . -name "*gcp*.adoc" > tmp.docx
#
# Run a sed substutition to  generate the new filename without aap-
#
while read -r line; do 
  newname=$(echo $line | sed 's/aap-gcp/gcp/g')
  mv $line $newname
done < tmp.docx
#
# Clean up temporary files
rm tmp.docx
