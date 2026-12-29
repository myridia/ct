#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "building the Debian package"
run cd make_deb/src
run dpkg-buildpackage -us -uc -b
run cd "$ROOT"
step "built packages"
run ls -lh make_deb/*.deb
