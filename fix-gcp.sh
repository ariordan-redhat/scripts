#!/bin/bash
#
# This script searches all GCP files in the aap-docs repo and changes aap-gcp to gcp
#
# To operate this script, run the following command from the /stories directory in your AAP docs repo:
# fix-gcp.sh
#
# List all GCP files
find . -name "*gcp*.adoc" > tmp.docx
#
# Run a sed substutition to eliminate the aap- instances
#
while read line; do 
  sed -r -i.bak s/aap-gcp/gcp/g $line
  echo "$line includes aap-gcp"
done < tmp.docx
#
# Clean up temporary files
rm tmp.docx
rm *.bak
