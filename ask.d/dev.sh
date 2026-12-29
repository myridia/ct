#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "starting ct, restarts on code changes, stop with Ctrl+C"
run cargo watch --no-gitignore -w src/ -w ct_nox/src -x run
