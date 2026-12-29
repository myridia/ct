#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "building and starting ct"
run cargo run
