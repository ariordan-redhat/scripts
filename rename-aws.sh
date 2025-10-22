#!/bin/bash
#
# This script finds AWS files in the aap-docs repo and renames the files: aap-aws to aws
#
# To operate this script, run the following command from the top-level directory in your AAP docs repo:
# rename-aws.sh
#
# List all AWS files
find . -name "*aws*.adoc" > tmp.docx
#
# Run a sed substutition to  generate the new filename without aap-
#
while read -r line; do 
  newname=$(echo $line | sed 's/aap-aws/aws/g')
  mv $line $newname
done < tmp.docx
#
# Clean up temporary files
rm tmp.docx
