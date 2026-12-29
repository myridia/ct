#!/bin/sh

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

show_menu() {
  printf "%s\n" '  ┌─────┬──────────────────────────────────────────────┐'
  printf "%s\n" '  │  ID │ Description                                  │'
  printf "%s\n" '  ├─────┼──────────────────────────────────────────────┤'
  printf "%s\n" '  │     │ RUN                                          │'
  printf "%s\n" '  │  1  │ Dev - start ct, restart on code changes      │'
  printf "%s\n" '  │  2  │ Run - start ct once                          │'
  printf "%s\n" '  │  3  │ CLI - show the ct_nox help                   │'
  printf "%s\n" '  ├─────┼──────────────────────────────────────────────┤'
  printf "%s\n" '  │     │ BUILD                                        │'
  printf "%s\n" '  │ 11  │ Linux - release build of ct and ct_nox       │'
  printf "%s\n" '  │ 12  │ Windows - release build of ct and ct_nox     │'
  printf "%s\n" '  │ 13  │ Debian - build the .deb package              │'
  printf "%s\n" '  │ 14  │ Debian - install the built .deb package      │'
  printf "%s\n" '  │ 15  │ List - show the built files                  │'
  printf "%s\n" '  ├─────┼──────────────────────────────────────────────┤'
  printf "%s\n" '  │     │ SETUP                                        │'
  printf "%s\n" '  │ 21  │ Install - Linux and Debian build packages    │'
  printf "%s\n" '  │ 22  │ Install - Windows build tools                │'
  printf "%s\n" '  │ 23  │ Install - cargo-watch (needed by task 1)     │'
  printf "%s\n" '  ├─────┼──────────────────────────────────────────────┤'
  printf "%s\n" '  │     │ MAINTENANCE                                  │'
  printf "%s\n" '  │ 31  │ Check - cargo check                          │'
  printf "%s\n" '  │ 32  │ Comments - create missing .cmt files         │'
  printf "%s\n" '  │ 33  │ Permissions - owner 1000:33, group writable  │'
  printf "%s\n" '  ├─────┼──────────────────────────────────────────────┤'
  printf "%s\n" '  │     │ CLEANUP                                      │'
  printf "%s\n" '  │ 41  │ Clean - delete all build output              │'
  printf "%s\n" '  ├─────┼──────────────────────────────────────────────┤'
  printf "%s\n" '  │  0  │ Exit                                         │'
  printf "%s\n" '  └─────┴──────────────────────────────────────────────┘'
}

printf "\n  ct - Task Runner\n\n"

while true; do
  show_menu

  printf "  Enter Task ID: "
  read -r task || exit 0

  if [ "$task" = "0" ]; then
    printf "  Goodbye!\n"
    exit 0
  fi

  if [ "$task" = "1" ]; then
    "$SCRIPT_DIR/ask.d/dev.sh"
  elif [ "$task" = "2" ]; then
    "$SCRIPT_DIR/ask.d/run.sh"
  elif [ "$task" = "3" ]; then
    "$SCRIPT_DIR/ask.d/cli_help.sh"
  elif [ "$task" = "11" ]; then
    "$SCRIPT_DIR/ask.d/build_linux.sh"
  elif [ "$task" = "12" ]; then
    "$SCRIPT_DIR/ask.d/build_windows.sh"
  elif [ "$task" = "13" ]; then
    "$SCRIPT_DIR/ask.d/build_debian.sh"
  elif [ "$task" = "14" ]; then
    "$SCRIPT_DIR/ask.d/install_debian.sh"
  elif [ "$task" = "15" ]; then
    "$SCRIPT_DIR/ask.d/list_builds.sh"
  elif [ "$task" = "21" ]; then
    "$SCRIPT_DIR/ask.d/setup_linux.sh"
  elif [ "$task" = "22" ]; then
    "$SCRIPT_DIR/ask.d/setup_windows.sh"
  elif [ "$task" = "23" ]; then
    "$SCRIPT_DIR/ask.d/setup_cargo_watch.sh"
  elif [ "$task" = "31" ]; then
    "$SCRIPT_DIR/ask.d/check.sh"
  elif [ "$task" = "32" ]; then
    "$SCRIPT_DIR/ask.d/make_comments.sh"
  elif [ "$task" = "33" ]; then
    "$SCRIPT_DIR/ask.d/fix_permissions.sh"
  elif [ "$task" = "41" ]; then
    "$SCRIPT_DIR/ask.d/clean.sh"
  else
    printf "  Unknown task: %s\n" "$task"
  fi

  sleep 2
  printf "\n"
done
