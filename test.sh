#!/bin/sh
alias build-aap="~/repos/leviathin/runCCutil.sh"
alias opengc="open -a 'Google Chrome' build/tmp/en-US/html-single/index.html"
cd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles/aap-installation-guide
echo "Building aap-installation-guide"
build-aap
opengc
cd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles/aap-on-aws
echo "Building aap-on-aws"
