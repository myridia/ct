#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "installing cargo-watch"
run cargo install cargo-watch
