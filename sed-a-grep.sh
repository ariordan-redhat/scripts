grep -l "Before Pulling" *.adoc| xargs sed -i '' 's/Before Pulling/Before pulling/g'
