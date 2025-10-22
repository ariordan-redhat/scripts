#!/bin/sh
alias build-aap="~/repos/leviathin/runCCutil.sh"
alias opengc="open -a 'Google Chrome' build/tmp/en-US/html-single/index.html"
#
cd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles/catalog/getting-started
echo "Building catalog/getting-started"
build-aap
opengc
cd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles/catalog/itsm-integration
echo "Building catalog/itsm-integration"
build-aap
opengc
cd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles/catalog/lifecycle
echo "Building catalog/lifecycle"
build-aap
opengc
cd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles/catalog/managing-products
echo "Building catalog/managing-products"
build-aap
opengc
cd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles/catalog/onboarding
echo "Building catalog/onboarding"
build-aap
opengc
cd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles/catalog/receptor
echo "Building catalog/receptor"
build-aap
opengc
cd /Users/ariordan/repos/red-hat-ansible-automation-platform-documentation/downstream/titles/catalog/support-matrix
echo "Building catalog/support-matrix"
build-aap
opengc

