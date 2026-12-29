#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "building ct and ct_nox for Windows"
run cargo build --release --workspace --target x86_64-pc-windows-gnu
step "built files"
run ls -lh target/x86_64-pc-windows-gnu/release/ct.exe target/x86_64-pc-windows-gnu/release/ct_nox.exe
