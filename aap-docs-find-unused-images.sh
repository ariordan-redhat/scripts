#!/bin/bash
#
# This script lists assemblies and modules that aren't used in any titles.
#
# To operate this script, run the following command from the /downstream directory in your AAP docs repo:
# find-unused-images.sh
# the images files are listed in the unused-images.txt file
#
# List all instances of images in assembly and module files in a temporary file
if [[ -e ./used-images.txt ]]; then rm ./used-images.txt; fi
find ./modules ./assemblies -name "*.adoc" | xargs grep -h "^image:" > used-images.txt
sed  -i.bak s/.png.*$//g used-images.txt
sed -i.bak s/image:://g used-images.txt
sed -i.bak s/image://g used-images.txt
sort -u used-images.txt -o temp.txt
mv temp.txt used-images.txt
#
# List all image files in another temp file
if [[ -e ./all-images.txt ]]; then rm ./all-images.txt; fi
find ./images -type f  | sed s/..images.//g >> all-images.txt
sed  -i.bak s/.png//g all-images.txt
#
# Sort the atree output and delete duplicate lines
# if [[ -e ./images-used.txt ]]; then rm ./images-used.txt; fi
#
# save a list of used images in a temporary file:
# cat used-images.txt| xargs grep "^image:" >> used-images.adoc
grep -vFf "all-images.txt" "used-images.txt"
