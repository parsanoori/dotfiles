#!/usr/bin/env bash

main() (
  set -euo pipefail
  checkout=$(mktemp -d)
  trap 'rm -rf -- "$checkout"' EXIT
  git clone --depth 1 https://github.com/parsanoori/dotfiles.git "$checkout"
  bash "$checkout/install.sh" "$@"
)

main "$@"
