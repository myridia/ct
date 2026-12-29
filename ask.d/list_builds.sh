#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "built files"
found=0
for f in target/debug/ct target/debug/ct_nox target/release/ct target/release/ct_nox \
  target/x86_64-pc-windows-gnu/release/ct.exe target/x86_64-pc-windows-gnu/release/ct_nox.exe \
  make_deb/*.deb; do
  if [ -f "$f" ]; then
    ls -lh "$f"
    found=1
  fi
done
[ "$found" -eq 1 ] || echo "  nothing built yet"
