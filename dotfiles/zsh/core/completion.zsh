# --- Colored completions + menu highlighting ---
export CLICOLOR=1

# GNU ls and Zsh completions
LS_COLORS='di=1;96:ln=1;38;5;208:so=1;32:pi=1;33:ex=1;32:bd=1;34;46:cd=1;34;43:su=1;30;41:sg=1;30;46:tw=1;30;42:ow=1;30;43:fi=0:or=1;31:mi=1;31:ma=45;30;1'
# macOS BSD ls
export LSCOLORS='ExFxCxDxCxEgedabagacad'
# eza-specific colors
export EZA_COLORS="$(
  printf '%s:' \
    {ur,uw,ux,ue,gr,gw,gx,tr,tw,tx,su,sf,xa,oc,xx,lc,lm,in,bl,lp}='38;5;246' \
    {uu,un,uR,gu,gn,gR}='38;5;253' \
    {nb,nk,ub,uk}=32 \
    {nm,ng,nt,um,ug,ut}='1;32' \
    sc=0 \
    da='38;5;249'
)"

# Zsh completion styling
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Enable the menu: highlights the current selection, arrow keys navigate.
zstyle ':completion:*' menu select

# Apply LS_COLORS to the completion listings (colored file/dir names).
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Case-insensitive matching 
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'

# Show hidden files
_comp_options+=(globdots)


# --- Completion behaviour ---

# Prefix-based history search on Up/Down arrows
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

bindkey '^[[A' up-line-or-beginning-search      # Up arrow
bindkey '^[[B' down-line-or-beginning-search    # Down arrow

# Also bind the terminfo variants (some terminals send different codes)
bindkey "${terminfo[kcuu1]}" up-line-or-beginning-search   2>/dev/null
bindkey "${terminfo[kcud1]}" down-line-or-beginning-search 2>/dev/null
# Bind Shift+Tab
bindkey '^[[Z' reverse-menu-complete

# ls shortcuts (eza)
alias ls='eza --git --group-directories-first'
alias ll='ls -lh'
alias la='ls -alh'
alias lt='eza --tree --level=2'

