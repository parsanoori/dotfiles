# Loaded by install.sh after platform and component selection.
install_rustup_formatter() {
  if ! rustup default >/dev/null 2>&1; then
    rustup default stable
  fi
  rustup component add rustfmt
}

install_packages() {
  local packages=(curl git)
  local brew_path candidate brew_script brew_environment
  if [[ "$platform" == arch ]]; then
    "$want_zsh" && packages+=(zsh aria2 coreutils nvm openvpn bluez bluez-utils thefuck
      zsh-theme-powerlevel10k ttf-meslo-nerd-font-powerlevel10k)
    "$want_neovim" && packages+=(neovim ripgrep wl-clipboard xclip gcc make tree-sitter-cli tar gzip
      unzip lua-language-server gopls go rust-analyzer stylua prettier python-isort python-black)
    "$want_hyprland" && packages+=(hyprland hyprpaper hyprlock waybar kitty dolphin wofi wireplumber
      playerctl brightnessctl ttf-hack-nerd noto-fonts-cjk xdg-desktop-portal-hyprland
      mpd mpc foot ncmpcpp pavucontrol swaync)
    if "$want_neovim" && ! rustfmt --version >/dev/null 2>&1; then
      if pacman -Q rustup >/dev/null 2>&1; then
        install_rustup_formatter
      else
        packages+=(rust)
      fi
    fi
    if ! pacman -T "${packages[@]}" >/dev/null; then
      sudo pacman -Syu --needed "${packages[@]}"
    fi
  else
    brew_path=$(command -v brew || true)
    if [[ -z "$brew_path" ]]; then
      for candidate in /opt/homebrew/bin/brew /usr/local/bin/brew; do
        if [[ -x "$candidate" ]]; then brew_path=$candidate; break; fi
      done
    fi
    if [[ -z "$brew_path" ]]; then
      brew_script="$scratch/homebrew-install.sh"
      curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh -o "$brew_script"
      /bin/bash "$brew_script"
      for candidate in /opt/homebrew/bin/brew /usr/local/bin/brew; do
        if [[ -x "$candidate" ]]; then brew_path=$candidate; break; fi
      done
      if [[ -z "$brew_path" ]]; then
        printf 'Homebrew was not found after installation.\n' >&2
        return 1
      fi
    fi
    brew_environment=$("$brew_path" shellenv)
    eval "$brew_environment"
    packages+=(coreutils diffutils)
    "$want_zsh" && packages+=(zsh powerlevel10k aria2 nvm openvpn pyenv dnsmasq thefuck)
    "$want_neovim" && packages+=(neovim ripgrep tree-sitter-cli lua-language-server gopls go
      rust-analyzer stylua prettier isort black)
    if "$want_neovim" && ! rustfmt --version >/dev/null 2>&1; then
      if command -v rustup >/dev/null; then
        install_rustup_formatter
      else
        packages+=(rust)
      fi
    fi
    "$brew_path" install "${packages[@]}"
    if "$want_zsh"; then
      "$brew_path" install --cask iterm2 font-meslo-lg-nerd-font
    fi
    move_command=gmv
    diff_command=gdiff
  fi
}

install_zsh_dependencies() {
  if [[ ! -s "$HOME/antigen.zsh" ]]; then
    curl -fsSL https://raw.githubusercontent.com/zsh-users/antigen/v2.2.3/bin/antigen.zsh -o "$scratch/antigen.zsh"
    zsh -n "$scratch/antigen.zsh"
    install_config "$scratch/antigen.zsh" "$HOME/antigen.zsh"
  fi
  # Load the shipped bundle list without running the user's existing .zshrc.
  zsh -f -c 'source "$1"' dotfiles "$repo_dir/shell/.antigenrc"
}

install_neovim_dependencies() {
  mkdir -p "$scratch/nvim"
  cp -- "$repo_dir/config/nvim/nvim-pack-lock.json" "$scratch/nvim/"
  XDG_CONFIG_HOME="$scratch" NVIM_APPNAME=nvim nvim --headless -u NONE -i NONE \
    -l "$repo_dir/scripts/neovim-dependencies.lua"
}
