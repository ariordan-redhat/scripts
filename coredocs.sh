#!/bin/sh
pushd /Users/ariordan/repos/ansible/docs/docsite
make coredocs
open -a 'Google Chrome' _build/html

popd
