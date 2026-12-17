# --- Initialization ---
autoload -Uz add-zsh-hook add-zle-hook-widget
zmodload zsh/datetime
setopt prompt_subst

# --- State ---
typeset -g _prompt_git=''
typeset -g _prompt_duration=''
typeset -g _prompt_venv=''
typeset -g _prompt_mode='❯'
typeset -g _prompt_char='%F{15}❯%f'
typeset -gi _prompt_status=0
typeset -gF _prompt_start=0

# --- Git status ---
_prompt_update_git() {
  _prompt_git=''
  [[ "$PWD" == "$HOME" ]] && return 0

  local output line branch flags='' xy
  local -i staged=0 modified=0 untracked=0 conflicted=0

  output=$(command git status --porcelain=v1 --branch 2>/dev/null) || return 0

  for line in ${(f)output}; do
    case "$line" in
      '## '*)
        branch="${line#\#\# }"
        branch="${branch%%...*}"
        branch="${branch#No commits yet on }"
        branch="${branch#Initial commit on }"
        ;;
      '?? '*) untracked=1 ;;
      '!! '*) ;;
      *)
        xy="${line[1,2]}"
        case "$xy" in
          DD|AU|UD|UA|DU|AA|UU) conflicted=1 ;;
          *)
            [[ "${xy[1]}" != ' ' ]] && staged=1
            [[ "${xy[2]}" != ' ' ]] && modified=1
            ;;
        esac
        ;;
    esac
  done

  (( $#branch > 32 )) && branch[13,-13]='…'
  branch="${branch//\%/%%}"

  (( conflicted )) && flags+='%F{196}✗%f'
  (( staged ))     && flags+='%F{30}✔%f'
  (( modified ))   && flags+='%F{178}!%f'
  (( untracked ))  && flags+='%F{39}?%f'

  _prompt_git=" %F{40}${branch}%f"
  [[ -n "$flags" ]] && _prompt_git+=" $flags"

  return 0
}

# --- Command duration ---
_prompt_preexec() {
  _prompt_start=$EPOCHREALTIME
}

_prompt_update_duration() {
  _prompt_duration=''
  (( _prompt_start > 0 )) || return 0

  local -i elapsed=$(( EPOCHREALTIME - _prompt_start ))
  _prompt_start=0

  (( elapsed >= 3 )) && _prompt_duration="%F{101}${elapsed}s%f "
  return 0
}

# --- Virtual environment ---
_prompt_update_venv() {
  _prompt_venv=''
  [[ -z "$VIRTUAL_ENV" ]] && return 0

  local name="${VIRTUAL_ENV:t}"
  _prompt_venv="%F{37}${name//\%/%%}%f"
}

# --- Prompt character ---
_prompt_update_char() {
  local color=15
  (( _prompt_status != 0 )) && color=196
  _prompt_char="%F{$color}${_prompt_mode}%f"
}

# --- Vi mode ---
_prompt_update_mode() {
  case "$KEYMAP" in
    vicmd) _prompt_mode='❮' ;;
    *)     _prompt_mode='❯' ;;
  esac

  _prompt_update_char
  zle reset-prompt
}

# --- Prompt updates ---
_prompt_precmd() {
  _prompt_status=$?
  _prompt_mode='❯'

  _prompt_update_duration
  _prompt_update_git
  _prompt_update_venv
  _prompt_update_char

  return 0
}

# --- Hooks ---
add-zsh-hook preexec _prompt_preexec
add-zsh-hook precmd _prompt_precmd
add-zle-hook-widget keymap-select _prompt_update_mode

# --- Layout ---
PROMPT='%F{15}%n%f%F{111}@%m%f %F{31}%3~%f${_prompt_git} ${_prompt_char} '
RPROMPT='${_prompt_duration}${_prompt_venv}'
