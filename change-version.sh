#!/bin/bash
#
# This script searches all .adoc files in a repo and changes OldWord to NewWord
#
# To operate this script, run the following command from the /downstream directory in the AAP repo:
# change-a-word.sh OldWord NewWord
#
# List all .adoc files that contain OldWord in a temporary file
OldString="}PlatformVers"
NewString="PlatformVers}"
# OldString="red_hat_ansible_automation_platform/2.4"
# NewString="red_hat_ansible_automation_platform/{}PlatformVers"
find . -name "*.adoc" | xargs grep -l $OldString > tmp.docx
#
# Run a sed substutition to change the word from OldWord to NewWord
#
while read line; do 
  sed -r -i '' "s|${OldString}|${NewString}|g" $line
done < tmp.docx
#
# Delete temporary file
rm tmp.docx
