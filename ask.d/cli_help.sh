#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "building ct_nox and showing its help"
run cargo run -p ct_nox -- --help
