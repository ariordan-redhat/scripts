#!/bin/sh
outputfile=$1
echo $outputfile
searchterm="link:\|image:\|xref:"

# List all files containing images, xrefs, or links
grep -nr --include \*.adoc "$searchterm" ./ > $outputfile

cp $outputfile ~/Documents/spare/file1.txt

# Replace double :: with single :
echo "Replace double :: with single :"
sed -i.bak 's/::/:/g'  $outputfile

# Remove text before and after "image[<text>]"
tail -5 $outputfile
sed -r -i.bak 's/(^.*:[0-9]*:).*(image:.*\]).*$/\1 \2/g' $outputfile
sed -r -i.bak 's/(^.*:[0-9]*:).*(xref:.*\]).*$/\1 \2/g' $outputfile
sed -r -i.bak 's/(^.*:[0-9]*:).*(link:.*\]).*$/\1 \2/g' $outputfile
# sed -r -i.bak "s/(^.*:[0-9]*:).*($searchterm:.*\]).*$/\1 \2/g" $outputfile
tail -5 $outputfile

# Remove commas
sed -r -i.bak 's/,/ /g' $outputfile

# Replace first 3 colons with commas
echo "Replace first 3 colons with commas"
# sed -r -i.bak 's/:/§/;s/:/§/;s/:/§/' $outputfile
# sed -r -i.bak 's/§/,/g' $outputfile
sed -r -i.bak 's/:/,/;s/:/,/;s/:/,/' $outputfile

# Put alt text in a separate column
# sed -r -i.bak 's/\[/, \[/g' $outputfile
# tail -5 $outputfile

# Display final search results
# cat $outputfile
tail -5 $outputfile
