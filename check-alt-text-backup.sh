#!/bin/sh
outputfile=$1
echo $outputfile
searchterm="link:\|image:\|xref:"
separator=":"

# List all files containing images, xrefs, or links
# grep -nr --include \*.adoc "$searchterm" ./ > ~/Documents/spare/tmplink.txt
grep -nr --include \*.adoc "$searchterm" ./ > $outputfile

# Replace double :: with single :
# sed -i.bak 's/::/:/g'  ~/Documents/spare/tmplink.txt
sed -i.bak 's/::/:/g'  $outputfile

# remove text after image []
# sed -i.bak 's|\(.*\)\] .*$|\1|g'  ~/Documents/spare/tmplink.txt

# Remove text before and after "image[<text>]"
# sed -r -i.bak 's/(^.*:[0-9]*:).*(image:.*\]).*$/\1 \2/g' ~/Documents/spare/tmplink.txt
# sed -r -i.bak 's/(^.*:[0-9]*:).*(xref:.*\]).*$/\1 \2/g' ~/Documents/spare/tmplink.txt
# sed -r -i.bak 's/(^.*:[0-9]*:).*(link:.*\]).*$/\1 \2/g' ~/Documents/spare/tmplink.txt
sed -r -i.bak 's/(^.*:[0-9]*:).*(image:.*\]).*$/\1 \2/g' $outputfile
sed -r -i.bak 's/(^.*:[0-9]*:).*(xref:.*\]).*$/\1 \2/g' $outputfile
sed -r -i.bak 's/(^.*:[0-9]*:).*(link:.*\]).*$/\1 \2/g' $outputfile

# Remove commas
# sed -r -i.bak s/,//g ~/Documents/spare/tmplink.txt
sed -r -i.bak s/,//g $outputfile

# Replace colons with commas
# sed -r -i.bak s/:/,/g ~/Documents/spare/tmplink.txt
sed -r -i.bak s/:/,/g $outputfile

# Display final search results
# cat ~/Documents/spare/tmplink.txt
cat $outputfile
