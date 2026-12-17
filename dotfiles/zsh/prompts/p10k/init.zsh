# Initialize Powerlevel10k
if [[ ! -r /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme ]]; then
  print -u2 -- "[zsh] Powerlevel10k is not installed"
  return 1
fi

source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
source "${ZSH_CONFIG}/prompts/p10k/config.zsh"
