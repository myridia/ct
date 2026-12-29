#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "checking ct and ct_nox"
run cargo check --workspace
