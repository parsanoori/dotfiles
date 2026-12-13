#!/usr/bin/env bash
set -euo pipefail

install_zsh=false
case "${1:-}" in
  --with-zsh) install_zsh=true; shift ;;
  -h|--help) printf 'Usage: %s [--with-zsh]\n' "${0##*/}"; exit 0 ;;
esac
if (( $# )); then
  printf 'Usage: %s [--with-zsh]\n' "${0##*/}" >&2
  exit 2
fi

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
config_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}
zsh_dir=${ZDOTDIR:-"$HOME"}
config_names=(nvim hypr waybar kitty)
shell_names=(.zshrc .zsh_aliases .zsh_funcs .antigenrc)

# Check the checkout before touching the destination.
for name in "${config_names[@]}"; do
  test -d "$repo_dir/config/$name"
done
if "$install_zsh"; then
  for name in "${shell_names[@]}"; do
    test -f "$repo_dir/shell/$name"
  done
fi

# Serialize runs for this home directory.
exec 9<"$HOME"
if ! flock -n 9; then
  printf 'Could not lock %s for installation.\n' "$HOME" >&2
  exit 1
fi

install_config() {
  local source=$1 destination=$2 parent name stage backup
  parent=$(dirname -- "$destination")
  name=${destination##*/}
  if [[ -e "$destination" && ! -L "$destination" ]] &&
      diff -qr --no-dereference -- "$source" "$destination" >/dev/null; then
    printf 'Already current %s\n' "$destination"
    return
  fi

  mkdir -p -- "$parent"
  stage=$(mktemp -d -- "$parent/.dotfiles-stage.XXXXXXXX")
  if ! cp -R -- "$source" "$stage/$name"; then
    rm -rf -- "$stage"
    return 1
  fi

  backup=
  if [[ -e "$destination" || -L "$destination" ]]; then
    backup=$(mktemp -d -- "$parent/.dotfiles-backup.XXXXXXXX")
    if ! mv -T -- "$destination" "$backup/$name"; then
      rmdir -- "$backup"
      rm -rf -- "$stage"
      return 1
    fi
    printf 'Backed up %s to %s\n' "$destination" "$backup/$name"
  fi
  if ! mv -T -- "$stage/$name" "$destination"; then
    if [[ -n "$backup" && ! -e "$destination" && ! -L "$destination" ]]; then
      mv -T -- "$backup/$name" "$destination"
      rmdir -- "$backup"
    fi
    printf 'Could not install %s. Staged copy is at %s\n' "$destination" "$stage/$name" >&2
    return 1
  fi
  rmdir -- "$stage"
  printf 'Installed %s\n' "$destination"
}

for name in "${config_names[@]}"; do
  install_config "$repo_dir/config/$name" "$config_dir/$name"
done
if "$install_zsh"; then
  for name in "${shell_names[@]}"; do
    install_config "$repo_dir/shell/$name" "$zsh_dir/$name"
  done
fi
