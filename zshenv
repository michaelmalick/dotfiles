## Zsh Environment Setup
##
## Zsh config files + load order
##  1. .zshenv   -> every zsh reads it, including scripts
##     - Limit to exports
##  2. .zprofile -> only login shells read it, once per session
##     - path variables (macOS sets path in /etc/zprofile first)
##  3. .zshrc    -> only interactive shells read it
##     - prompts, aliases, etc.
##
## XDG_CONFIG_HOME  User specified config files
## XDG_CACHE_HOME   Temporary data
## XDG_DATA_HOME    Program created data files
## XDG_STATE_HOME   Program state -- logs, history, etc.

export EDITOR=vim
export VISUAL=vim
export SHELL_SESSIONS_DISABLE=1

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export R_PROFILE_USER="$XDG_CONFIG_HOME/R/Rprofile"
export IPYTHONDIR="$XDG_CONFIG_HOME/ipython"
export COPILOT_HOME="$XDG_CONFIG_HOME/copilot"
export PYTHON_HISTORY="$XDG_STATE_HOME/python/history"

FZF_DEFAULT_OPTS=' --reverse --exact '
FZF_DEFAULT_OPTS+='--height 80% '
FZF_DEFAULT_OPTS+="--preview 'cat {}' "
FZF_DEFAULT_OPTS+='--preview-window hidden '
FZF_DEFAULT_OPTS+='--bind=f2:toggle-preview '
FZF_DEFAULT_OPTS+='--bind=ctrl-a:select-all '
FZF_DEFAULT_OPTS+='--bind=ctrl-u:deselect-all '
FZF_DEFAULT_OPTS+='--info=inline-right '
FZF_DEFAULT_OPTS+='--gutter " " '
FZF_DEFAULT_OPTS+='--pointer "→" '
FZF_DEFAULT_OPTS+='--marker "✔" '
FZF_DEFAULT_OPTS+='--color '
FZF_DEFAULT_OPTS+='fg:-1,bg:-1,'
FZF_DEFAULT_OPTS+='hl:1,hl+:1,'
FZF_DEFAULT_OPTS+='fg+:6,bg+:-1',
FZF_DEFAULT_OPTS+='gutter:-1,scrollbar:12'
export FZF_DEFAULT_OPTS
export FZF_DEFAULT_COMMAND='rg --files --hidden --no-require-git --glob "!.git/*"'

