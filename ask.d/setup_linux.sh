#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "installing the libraries and the Debian package tools"
run sudo apt-get update
run sudo apt-get install -y build-essential debhelper fakeroot pkg-config libclang-dev libgtk-3-dev libxcb-render0-dev libxcb-shape0-dev libxcb-xfixes0-dev libxkbcommon-dev libssl-dev
