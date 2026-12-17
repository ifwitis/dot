if ! command -v starship &>/dev/null; then
  print -u2 -- "[zsh] Starship is not installed"
  return 1
fi

export STARSHIP_CONFIG="$ZSH_CONFIG/prompts/starship/starship.toml"

eval "$(starship init zsh)"
