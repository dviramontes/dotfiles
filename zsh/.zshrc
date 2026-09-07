# ~/.zshrc

# History
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000
setopt append_history
setopt share_history
setopt hist_ignore_dups

# Completion
autoload -Uz compinit
compinit

# Prompt: user@host current-directory
autoload -Uz colors && colors
PROMPT='%F{green}%n@%m%f %F{blue}%~%f %# '

# User aliases
[[ -r "$HOME/.alias.sh" ]] && source "$HOME/.alias.sh"


# Activate mise-managed tools
eval "$(mise activate zsh)"
