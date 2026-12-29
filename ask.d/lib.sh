#!/bin/sh

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT" || exit 1

if [ -f "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi

step() {
  printf "  ...%s\n" "$*"
}

run() {
  printf "  $ %s\n" "$*"
  "$@"
  rc=$?
  if [ "$rc" -ne 0 ]; then
    printf "  ERROR: exit code %s\n" "$rc"
    exit "$rc"
  fi
}
