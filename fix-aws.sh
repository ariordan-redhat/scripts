#!/bin/bash
#
# This script searches all AWS files in the aap-docs repo and changes aap-aws to aws
#
# To operate this script, run the following command from the /stories directory in your AAP docs repo:
# fix-aws.sh
#
# List all AWS files
find . -name "*aws*.adoc" > tmp.docx
#
# Run a sed substutition to eliminate the aap- instances
#
while read line; do 
  sed -r -i.bak s/aap-aws/aws/g $line
  echo "$line includes aap-aws"
done < tmp.docx
#
# Clean up temporary files
rm tmp.docx
