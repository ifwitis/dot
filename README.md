# dot 
welcome to my silly dotfiles :3

### Repo layout
Up-to-date as of 2026-12-16
```text
dot/
├── dotfiles/
│   ├── bash/          # Arch, Windows, and WSL shell configurations
│   ├── ghostty/       # Terminal appearance, keybindings, and GLSL shaders
│   ├── git/           # Git configuration and hooks
│   ├── gnupg/         # GnuPG configuration files
│   ├── hypr/          # Hyprland and wallpapers
│   ├── kitty/         # Alternative terminal configuration
│   ├── nvim/          # Neovim configuration and plugins
│   ├── opencode/      # OpenCode settings and commands
│   ├── tmux/          # Sessions, pane navigation, and status bar
│   ├── skills/        # Reusable agent workflows
│   ├── ssh/           # SSH configuration
│   └── zsh/           # Shell configuration and modular scripts
├── grub/              # GRUB configuration and themes
└── wallpapers/        # Desktop wallpapers
```

## Setup (MacOS)

### Dependencies

Install [Homebrew](https://brew.sh/), then run:

```sh
# core dependencies
brew install git neovim tmux zoxide bat eza ripgrep fd fastfetch
brew install --cask ghostty font-liberation-nerd-font

# optional tools
brew install uv imagemagick chafa cmake bat tealdeer tree-sitter-cli

# optional zsh prompts
brew install powerlevel10k  # current default
brew install starship
```

Requires Neovim 0.13.0+. Install [NVM](https://github.com/nvm-sh/nvm) if using Node.js. Install a C++ compiler of your choice for the competitive programming helper functions.

### Clone the repo

```sh
git clone https://github.com/ifwitis/dot.git ~/dot
cd ~/dot
```

### Personal symlinks

Make sure to backup any existing configurations before creating symlinks. 

```sh
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
DOTFILES="$HOME/dot/dotfiles"

mkdir -p "$CONFIG_HOME" "$HOME/.config"

ln -s "$DOTFILES/fastfetch" "$HOME/.config/fastfetch"
ln -s "$DOTFILES/ghostty" "$HOME/.config/ghostty"
ln -s "$DOTFILES/git" "$HOME/.config/git"
ln -s "$DOTFILES/ssh/config" ~/.ssh/config
ln -s "$DOTFILES/tmux/.tmux.conf" "$HOME/.tmux.conf"
ln -s "$DOTFILES/nvim" "$CONFIG_HOME/nvim"
ln -s "$DOTFILES/zsh/.zshrc" "$HOME/.zshrc"
ln -s "$DOTFILES/zsh" "$CONFIG_HOME/zsh"
```

Adjust for your own machine-specific paths, fonts, and dependencies as needed.

### zsh
```text
zsh/
├── .zshrc                  # main config + entry point, WIP
├── core/                   # core zsh behavior
│   └── completion.zsh      
├── scripts/                # miscellaneous scripts 
│   ├── comp_prog.zsh               # C++ helpers for CF
│   ├── ghostty.zsh                 # Ghostty config management CLI
│   └── hud.zsh                     # F12 terminal HUD toggle
└── prompts/                # prompt rendering configs
    ├── native/
    │   └── init.zsh
    ├── p10k/
    │   ├── init.zsh
    │   └── config.zsh
    └── starship/
        ├── init.zsh
        └── starship.toml
```

Set `ZSH_PROMPT_ENGINE` in `.zshrc` to select a prompt rendering config:
```sh
ZSH_PROMPT_ENGINE="p10k"    # Default: p10k, Alternatives: native, starship
```

Store private secrets and environment variables outside the repository:
```sh
umask 077
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/local"
touch "${XDG_CONFIG_HOME:-$HOME/.config}/local/secrets" # Default path recognized in .zshrc
chmod 600 "${XDG_CONFIG_HOME:-$HOME/.config}/local/secrets"
```

## Additional Notes
> [!NOTE] Currently using an unstable release of tmux: `next-3.9` in order to obtain the `pane-border-type separate` option.

To use the same tmux configuration, with tmux already installed and running, apply the following:
```sh
brew unlink tmux
brew install --HEAD tmux
tmux kill-server
tmux
tmux -V
```
