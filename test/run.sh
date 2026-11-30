#!/bin/sh
# Usage: test/run.sh vim|nvim
set -e
cd "$(dirname "$0")/.."
case "$1" in
  vim)  set -- vim --clean -N -es ;;
  nvim) set -- nvim --clean --headless ;;
  *)    echo "usage: $0 vim|nvim" >&2; exit 2 ;;
esac
"$@" --cmd "set rtp^=$PWD" --cmd 'filetype plugin on | syntax on' \
  -S test/check.vim test/sample.m </dev/null
"$@" --cmd "set rtp^=$PWD" --cmd 'filetype plugin on | syntax on' \
  -S test/detect.vim </dev/null
