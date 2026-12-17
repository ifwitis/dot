clear

# Startup time tracker
zmodload zsh/datetime
zmodload zsh/complist
typeset -F START_TIME=$EPOCHREALTIME

# Debug startup
# zmodload zsh/zprof

# ========================================
# Completion
# ========================================

fpath=(${(uo)fpath})
autoload -Uz compinit
if [[ -n ${ZDOTDIR:-$HOME}/.zcompdump(#qN.mh+24) ]]; then
  compinit
else
  compinit -C   # use cached dump, skip security scan
fi

# ========================================
# Keybindings
# ========================================

# Tmux prefix
bindkey -r "^[/"    # Unbind /

# Vim mode + keybinds in terminal
bindkey -v 
bindkey -M viins '^A' beginning-of-line
bindkey -M viins '^E' end-of-line
bindkey -M viins '^?' backward-delete-char
bindkey -M viins '^H' backward-delete-char
bindkey -M viins '^W' backward-kill-word
bindkey -M viins '^U' backward-kill-line
bindkey -M viins '^R' history-incremental-search-backward
bindkey -M viins '^[^?' backward-kill-word
bindkey -M viins '^[^H' backward-kill-word

# ========================================
# Environment
# ========================================

typeset -U path PATH
path=(
  "$HOME/.juliaup/bin"    # Julia
  "$HOME/.opencode/bin"   # Opencode
  /Library/TeX/texbin     # MacTeX CLI
  "$HOME/.cargo/bin"      # Rust
  "$HOME/.bun/bin"        # Bun
  /opt/homebrew/bin       # Homebrew
  /opt/podman/bin         # Podman
  "$HOME/.local/bin"      
  /usr/local/bin
  /usr/bin
  /bin
  /usr/sbin
  /sbin
  /usr/libexec
)
export PATH
export GOPATH="$HOME/.local/share/go"   # Goland
export GPG_TTY="$TTY"                   # GPG
export NVM_DIR="$HOME/.nvm"             # NVM

# ========================================
# Lazy-loaded tools
# ========================================

# Unity CLI
unity() {
  unset -f unity
  . "/Users/user/.unity/env"
  unity "$@"
}

# Node version manager
_load_nvm() {
  unset -f nvm node npm npx corepack
  [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
  [[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
}
nvm()      { _load_nvm; nvm "$@"; }
node()     { _load_nvm; node "$@"; }
npm()      { _load_nvm; npm "$@"; }
npx()      { _load_nvm; npx "$@"; }
corepack() { _load_nvm; corepack "$@"; }

# ===========================================
# ===== Command Alternatives & Aliases ======
# ===========================================

# Startup
alias mreow='exec zsh'

# Zoxide
eval "$(zoxide init zsh)"
alias cd='z'

# Bat 
alias cat='bat'

# Eza aliases in ./core/completion.zsh

# ========================================
# Session integration
# ========================================

# Configure TMUX session terminal history to exist independently
if [ -n "$TMUX" ]; then
  # Create a hidden history directory if it doesn't exist
  mkdir -p "$HOME/.tmux_history"
  # Dynamically query the current session name
  CURRENT_SESSION=$(tmux display-message -p '#S')
  export HISTFILE="$HOME/.tmux_history/history_s_${CURRENT_SESSION}"
fi

# Prevent recursive neovim sessions
if [ -n "$NVIM" ]; then
  nvim() {
    if [ $# -eq 0 ]; then
      echo "Already inside Neovim (use :e or open a file directly)"
      return 1
    fi
    command nvim --server "$NVIM" --remote "$@"
  }
fi

# ========================================
# Configuration Boostrap
# ========================================

# ---------- Startup Logging ----------

_zsh_ok() {
  print -P -- "  %F{2}✓%f %F{6}$1%f $2"
}
_zsh_warn() {
  print -u2 -P -- "  %F{3}! WARN%f  $*"
}
_zsh_error() {
  print -u2 -P -- "  %F{1}✗ ERROR%f $*"
}
print -P "%F{8}╭─ Shell initialization ─╮%f"

# ---------- Config Fragments ----------

ZSH_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"

if [[ ! -d "$ZSH_CONFIG" ]]; then
  _zsh_error "Missing configuration directory: $ZSH_CONFIG"
  return 1
fi

for dir in "$ZSH_CONFIG"/{core,scripts}; do
  if [[ ! -d "$dir" ]]; then
    _zsh_warn "Missing directory: ${dir:t}/"
    continue
  fi

  for module in "$dir"/*.zsh(N-.); do
    if [[ ! -r "$module" ]]; then
      _zsh_error "Cannot read ${dir:t}/${module:t}"
      continue
    fi

    if source "$module"; then
      _zsh_ok "${dir:t}" "${module:t}"
    else
      _zsh_error "Failed to load ${dir:t}/${module:t}"
    fi
  done
done

unset dir module

# ---------- Environment Variables ----------
if [[ -r "${XDG_CONFIG_HOME:-$HOME/.config}/local/secrets" ]]; then
  if source "${XDG_CONFIG_HOME:-$HOME/.config}/local/secrets"; then
    _zsh_ok "local" "secrets"
  else
    _zsh_error "Failed to load local/secrets"
  fi
fi

# ========================================
# Prompt Renderer
# ========================================

ZSH_PROMPT_ENGINE="p10k"
case "$ZSH_PROMPT_ENGINE" in
  p10k|native|starship)
    if [[ -r "$ZSH_CONFIG/prompts/$ZSH_PROMPT_ENGINE/init.zsh" ]]; then
      if source "$ZSH_CONFIG/prompts/$ZSH_PROMPT_ENGINE/init.zsh"; then
        _zsh_ok "prompt" "$ZSH_PROMPT_ENGINE"
      else
        _zsh_error "Failed to initialize $ZSH_PROMPT_ENGINE"
      fi
    else
      _zsh_error "Missing prompts/$ZSH_PROMPT_ENGINE/init.zsh"
    fi
    ;;
  *)
    _zsh_error "Unknown prompt engine: $ZSH_PROMPT_ENGINE"
    ;;
esac

unfunction _zsh_ok _zsh_warn _zsh_error

# ====================================
# Startup Report
# ====================================

# Startup time calculation
typeset -F END_TIME=$EPOCHREALTIME
integer TOTAL_MS=$(( (END_TIME - START_TIME) * 1000 ))
print -P "%F{244}⚡ Shell initialized in ${TOTAL_MS}ms%f"

# Debug startup
# zprof

fastfetch
