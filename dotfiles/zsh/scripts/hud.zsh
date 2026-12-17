# Toggle no-UI mode with F12
toggle_hud() {
  if [[ -z "$HUD_HIDDEN" ]]; then
    export HUD_HIDDEN=1
    export OLD_PS1="$PS1"
    PS1=""
    tput civis       # Hide blinking cursor
    stty -echo       # Hide typed characters
    clear
  else
    unset HUD_HIDDEN
    PS1="$OLD_PS1"
    tput cnorm       # Restore cursor
    stty echo        # Restore typed characters
    clear
  fi
  zle reset-prompt
}
zle -N toggle_hud
bindkey '^[[24~' toggle_hud  # Bind F12 Key

