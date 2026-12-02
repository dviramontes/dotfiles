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

# User aliases and functions
[[ -r "$HOME/.alias.sh" ]] && source "$HOME/.alias.sh"
[[ -r "$HOME/.functions.sh" ]] && source "$HOME/.functions.sh"

# Activate mise-managed tools
eval "$(mise activate zsh)"

# Frecency-based directory jumping (rupa/z)
[[ -r /usr/share/z/z.sh ]] && source /usr/share/z/z.sh
