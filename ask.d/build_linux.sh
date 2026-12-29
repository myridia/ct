#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "building ct and ct_nox for Linux"
run cargo build --release --workspace
step "built files"
run ls -lh target/release/ct target/release/ct_nox
