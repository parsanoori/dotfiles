#!/usr/bin/env bash

main() (
  set -euo pipefail
  checkout=$(mktemp -d)
  trap 'rm -rf -- "$checkout"' EXIT
  curl -fsSL https://codeload.github.com/parsanoori/dotfiles/tar.gz/refs/heads/main -o "$checkout/dotfiles.tar.gz"
  tar -xzf "$checkout/dotfiles.tar.gz" -C "$checkout" --strip-components=1
  if [[ -t 2 ]]; then
    bash "$checkout/install.sh" "$@" </dev/tty
  else
    bash "$checkout/install.sh" "$@"
  fi
)

main "$@"
