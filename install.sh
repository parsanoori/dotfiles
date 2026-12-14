#!/usr/bin/env bash
set -euo pipefail

usage() {
  printf '%s\n' "Usage: ${0##*/} [--zsh] [--neovim] [--hyprland] [--dry-run]" \
    'With no component flags, install Zsh and Neovim, plus Hyprland on Arch-based Linux.' \
    'With component flags, install only the components named.'
}

want_zsh=false
want_neovim=false
want_hyprland=false
explicit=false
dry_run=false
for arg in "$@"; do
  case "$arg" in
    --zsh) want_zsh=true; explicit=true ;;
    --neovim) want_neovim=true; explicit=true ;;
    --hyprland) want_hyprland=true; explicit=true ;;
    --with-zsh) ;; # Legacy full-install flag.
    --dry-run) dry_run=true ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done

platform=
case "$(uname -s)" in
  Darwin) platform=macos ;;
  Linux)
    if [[ -r /etc/os-release ]]; then
      ID= ID_LIKE=
      source /etc/os-release
      if [[ " $ID $ID_LIKE " == *" arch "* ]] && command -v pacman >/dev/null; then
        platform=arch
      fi
    fi
    ;;
esac
if [[ -z "$platform" ]]; then
  printf 'Supported systems are Arch-based Linux (including Manjaro) and macOS.\n' >&2
  exit 1
fi
if ! "$explicit"; then
  want_zsh=true
  want_neovim=true
  if [[ "$platform" == arch ]]; then want_hyprland=true; fi
fi
if "$want_hyprland" && [[ "$platform" != arch ]]; then
  printf 'Hyprland is available only on Arch-based Linux in this installer.\n' >&2
  exit 2
fi
if "$dry_run"; then
  printf 'Platform: %s\n' "$platform"
  if "$want_zsh"; then printf 'Selected: zsh\n'; fi
  if "$want_neovim"; then printf 'Selected: neovim\n'; fi
  if "$want_hyprland"; then printf 'Selected: hyprland\n'; fi
  exit 0
fi
if (( EUID == 0 )); then
  printf 'Run the installer as your regular user. Pacman uses sudo when needed.\n' >&2
  exit 1
fi

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
config_dir=${XDG_CONFIG_HOME:-"$HOME/.config"}
zsh_dir=${ZDOTDIR:-"$HOME"}
shell_names=(.zshrc .zsh_aliases .zsh_funcs .antigenrc)
move_command=mv
diff_command=diff
desktop_configs=(hypr waybar kitty)

if "$want_zsh"; then
  for name in "${shell_names[@]}"; do test -f "$repo_dir/shell/$name"; done
fi
if "$want_neovim"; then
  test -f "$repo_dir/config/nvim/nvim-pack-lock.json"
fi
if "$want_hyprland"; then
  for name in "${desktop_configs[@]}"; do test -d "$repo_dir/config/$name"; done
fi

scratch=$(mktemp -d)
lock_dir="$HOME/.dotfiles-install.lock"
if ! mkdir -- "$lock_dir"; then
  rm -rf -- "$scratch"
  printf 'Could not acquire installation lock %s.\n' "$lock_dir" >&2
  exit 1
fi
trap 'rm -rf -- "$scratch"; rmdir -- "$lock_dir"' EXIT

install_config() {
  local source=$1 destination=$2 parent name stage backup
  parent=$(dirname -- "$destination")
  name=${destination##*/}
  if [[ -e "$destination" && ! -L "$destination" ]] &&
      "$diff_command" -qr --no-dereference -- "$source" "$destination" >/dev/null; then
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
    if ! "$move_command" -T -- "$destination" "$backup/$name"; then
      rmdir -- "$backup"
      rm -rf -- "$stage"
      return 1
    fi
    printf 'Backed up %s to %s\n' "$destination" "$backup/$name"
  fi
  if ! "$move_command" -T -- "$stage/$name" "$destination"; then
    if [[ -n "$backup" && ! -e "$destination" && ! -L "$destination" ]]; then
      "$move_command" -T -- "$backup/$name" "$destination"
      rmdir -- "$backup"
    fi
    printf 'Could not install %s. Staged copy is at %s\n' "$destination" "$stage/$name" >&2
    return 1
  fi
  rmdir -- "$stage"
  printf 'Installed %s\n' "$destination"
}

source "$repo_dir/scripts/dependencies.sh"
install_packages
if "$want_zsh"; then install_zsh_dependencies; fi
if "$want_neovim"; then install_neovim_dependencies; fi

if "$want_hyprland"; then
  for name in "${desktop_configs[@]}"; do
    install_config "$repo_dir/config/$name" "$config_dir/$name"
  done
fi
if "$want_neovim"; then
  install_config "$repo_dir/config/nvim" "$config_dir/nvim"
fi
if "$want_zsh"; then
  for name in "${shell_names[@]}"; do
    install_config "$repo_dir/shell/$name" "$zsh_dir/$name"
  done
fi
