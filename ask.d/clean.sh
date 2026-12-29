#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "deleting the build output, the next build starts from zero"
run cargo clean
if [ -d make_deb/src/target ]; then
  run rm -rf make_deb/src/target
fi
