#!/bin/bash
for i in `ls -d *`
do
  if [[ $i == "archive" || $i == "assemblies" || $i == "snippets" || $i == "templates" || $i == "journeys" || $i == "modules" || $i == "README.md" || $i == "images" || $i == "attributes" || $i == "aap-common" ]]
  then
    echo "Skipping $i : not a guide"
 else
    echo "Checking the following guide: $i"
    find $i -type f -name '*.adoc' | asciidoc-aware-link-check --stdin --quiet
  fi
done

