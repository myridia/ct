#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "setting owner 1000:33 and group write"
run sudo chown -R 1000:33 "$ROOT"
run chmod -R g+w "$ROOT"
