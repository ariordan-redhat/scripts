#!/bin/bash
#
# This script searches all guides in the AAP docset for a module or assembly.
#
# To operate this script, run the following command from the /titles directory in your AAP docs repo:
# whichguide <filename.adoc>
# Example command and output:
#  $ whichguide con-automation-savings-plan.adoc
#  ./analytics/automation-savings-planner/master.adoc includes con-automation-savings-plan.adoc
#
# List all master.adoc files
# The atree command lists all modules and assemblies in a guide.
# Run a grep in the atree output and print the output
while read line; do 
  whichguide.sh $line
done < unused-filenames.docx
# clean up temporary files
