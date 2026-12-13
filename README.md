# Dotfiles

My Neovim, Hyprland, and Zsh setup for Linux, with matching Waybar, Kitty, and Hyprlock configs.

## Install from GitHub

Run this command with curl, Bash, and Git installed. It downloads the latest `main` branch, installs the full setup, and removes the temporary checkout.

```bash
curl -fsSL https://raw.githubusercontent.com/parsanoori/dotfiles/main/bootstrap.sh | bash
```

From an existing checkout, run `bash install.sh`.

The installer uses standard Linux utilities, including `flock`, and runs as your user. Install the applications below with your distro's package manager. The installer copies app configs to `${XDG_CONFIG_HOME:-$HOME/.config}` and Zsh files to `${ZDOTDIR:-$HOME}`. It skips identical copies and moves each differing config into a private `.dotfiles-backup.*` directory beside its original location. To restore a backup, move the installed copy aside and move the saved file or directory back to the original path printed by the installer. Rerun the same command to update.

## Neovim

Use **Neovim 0.12** with Git and network access on first launch. The built-in `vim.pack` installs plugins using the checked-in lockfile. Mason manages Lua, Go, and Rust language servers. Install `ripgrep` for Telescope live grep and `wl-clipboard` for clipboard integration on Wayland. Conform uses the formatters available on your PATH, including StyLua, Prettier or prettierd, rustfmt, isort, and Black.

- Editor and search · [Neovim](https://neovim.io/), [Telescope](https://github.com/nvim-telescope/telescope.nvim), [Telescope fzf-native](https://github.com/nvim-telescope/telescope-fzf-native.nvim), [Plenary](https://github.com/nvim-lua/plenary.nvim)
- Language tools · [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), [Mason](https://github.com/mason-org/mason.nvim), [mason-lspconfig](https://github.com/mason-org/mason-lspconfig.nvim), [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter), [Conform](https://github.com/stevearc/conform.nvim)
- Completion · [nvim-cmp](https://github.com/hrsh7th/nvim-cmp), [LSP](https://github.com/hrsh7th/cmp-nvim-lsp), [buffer](https://github.com/hrsh7th/cmp-buffer), [path](https://github.com/hrsh7th/cmp-path), [command line](https://github.com/hrsh7th/cmp-cmdline), [LuaSnip](https://github.com/L3MON4D3/LuaSnip), [cmp_luasnip](https://github.com/saadparwaiz1/cmp_luasnip)
- Interface · [Tokyo Night](https://github.com/folke/tokyonight.nvim), [Lualine](https://github.com/nvim-lualine/lualine.nvim), [Neo-tree](https://github.com/nvim-neo-tree/neo-tree.nvim), [Nui](https://github.com/MunifTanjim/nui.nvim), [Web Devicons](https://github.com/nvim-tree/nvim-web-devicons), [Todo Comments](https://github.com/folke/todo-comments.nvim), [Startify](https://github.com/mhinz/vim-startify)

## Hyprland

This setup targets **Hyprland 0.57.2** and uses `hyprland.lua`. It retains the DP-1 and HDMI-A-1 layout and uses preferred settings for other monitors. Edit `config/hypr/monitors.lua` for your outputs and `config/hypr/input.lua` for your keyboard and mouse. The default keyboard layouts are US and Persian.

- Desktop · [Hyprland](https://hypr.land/), [Waybar](https://github.com/Alexays/Waybar), [Hyprlock](https://wiki.hypr.land/hypr-ecosystem/user/hyprlock/), [Hyprpaper](https://wiki.hypr.land/hypr-ecosystem/user/hyprpaper/)
- Launchers and fonts · [Kitty](https://sw.kovidgoyal.net/kitty/), [Dolphin](https://apps.kde.org/dolphin/), [Wofi](https://hg.sr.ht/~scoopta/wofi), [Hack Nerd Font](https://www.nerdfonts.com/), [Noto Sans CJK](https://github.com/notofonts/noto-cjk)
- Media and hardware keys · [WirePlumber](https://pipewire.pages.freedesktop.org/wireplumber/), [brightnessctl](https://github.com/Hummer12007/brightnessctl), [Playerctl](https://github.com/altdesktop/playerctl)

Hyprpaper loads the included `night.jpg` at startup. Hyprlock uses a solid background. Waybar's MPD and notification controls use [MPD](https://www.musicpd.org/) with its clients and [SwayNotificationCenter](https://github.com/ErikReider/SwayNotificationCenter), respectively.

## Zsh

The shell config can load [Antigen](https://github.com/zsh-users/antigen) from `~/antigen.zsh`, along with [Oh My Zsh](https://ohmyz.sh/), [Powerlevel10k](https://github.com/romkatv/powerlevel10k), [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions), [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting), [zsh-completions](https://github.com/zsh-users/zsh-completions), and [zsh-vi-mode](https://github.com/jeffreytse/zsh-vi-mode). It also picks up [nvm](https://github.com/nvm-sh/nvm) and [The Fuck](https://github.com/nvbn/thefuck) when available. The `download` helper uses [aria2](https://aria2.github.io/).

Put private settings in `${ZDOTDIR:-$HOME}/.zsh_local`, which Zsh sources if present. Copy these placeholders there and replace them with your own values.

```zsh
SIGNIN_USERNAME='mock-user'
SIGNIN_PASSWORD='mock-password'
AIRPODS_MAC='00:00:00:00:00:00'
```

`signin` uses the original login address. Set `SIGNIN_URL` in `.zsh_local` to override it. `signin` and `airpods` stop while their placeholders are set. `ovpn` reads credentials from a local file and accepts `OVPN_AUTH_FILE` and `OVPN_REDIRECT_SCRIPT` overrides. `restart_dnsmasq`, `pyenv-brew-relink`, and `iterm` retain their macOS dependencies.
