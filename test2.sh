#!/bin/sh
pushd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles
echo "a"
pwd
echo "aa"
find . -name *.adoc -mindepth 1 -maxdepth 2 -type d -exec  ls -l '{}' \;

popd
