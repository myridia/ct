#!/bin/sh
. "$(dirname "$0")/lib.sh"

deb=$(ls -t make_deb/ct_*.deb 2>/dev/null | head -n 1)
if [ -z "$deb" ]; then
  echo "  ERROR: no package in make_deb/ - run task 13 first"
  exit 1
fi
step "installing $deb"
run sudo apt-get install --reinstall "./$deb"
