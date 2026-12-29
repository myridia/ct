#!/bin/sh
. "$(dirname "$0")/lib.sh"

step "creating missing .cmt files"
find . \( -name target -o -name .git \) -prune -o -type f -name '*.rs' -print | while IFS= read -r src; do
  src=${src#./}
  dir=$(dirname "$src")
  pair="$dir/.comments.d/${src##*/}.cmt"
  [ -e "$pair" ] && continue
  mkdir -p "$dir/.comments.d"
  {
    printf '# Commentor comments for %s\n' "$src"
    printf '# This file pairs with the source file under .comments.d/<source>.cmt.\n'
    printf '# Marker: @N or @N-M, optionally followed by [a=start anchor,b=end anchor].\n'
    printf '# Get Commentor: https://commentor.myridia.com/\n\n'
    printf '@1\nAdd a comment for %s.\n' "$src"
  } > "$pair"
  echo "  created $pair"
done
step "done"
