## Interactive shell config

## Allow comments in prompt
setopt INTERACTIVE_COMMENTS

## History
[[ -d "$XDG_STATE_HOME/zsh" ]] || mkdir -p "$XDG_STATE_HOME/zsh"
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_DUPS
setopt HIST_REDUCE_BLANKS
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_VERIFY
setopt SHARE_HISTORY

## Colors in ls
export CLICOLOR=1

# Create python history dir
[[ -d ${PYTHON_HISTORY:h} ]] || mkdir -p ${PYTHON_HISTORY:h}

## Aliases
alias gl='git log --decorate --graph --date=short --oneline --all'
alias gv='nvim +GV +"autocmd BufWipeout <buffer> qall"'

## FZF
if command -v fzf &> /dev/null; then
  source <(fzf --zsh)  # keybindings + completion
fi

## Completion ----------------------------------------------
[[ -d "$XDG_CACHE_HOME/zsh" ]] || mkdir -p "$XDG_CACHE_HOME/zsh"
autoload -Uz compinit && compinit -d "$XDG_CACHE_HOME/zsh/zcompdump-$ZSH_VERSION"
zstyle ':completion:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"
zstyle ':completion:*' use-cache on
zstyle ':completion:*' list-colors ''
setopt no_list_beep

# Case-insensitive completion (foo matches Foo)
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'

# Enable menu selection with Tab
zstyle ':completion:*' menu select

# Nice formatting for completion lists
zstyle ':completion:*:messages' format '%F{green}%d%f'
zstyle ':completion:*:warnings' format '%F{red}No matches%f'

## Prompt --------------------------------------------------
## Git info via vcs_info:
##  - current branch (and action, e.g. rebase/merge)
##  - staged changes exist
##  - unstaged changes exist
autoload -Uz vcs_info add-zsh-hook
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:git:*' formats ' ⎇ %b%c%u'
zstyle ':vcs_info:git:*' actionformats ' ⎇ %b|%a%c%u'

# Symbols for staged/unstaged changes
zstyle ':vcs_info:git:*' stagedstr ' %F{green}●%f'
zstyle ':vcs_info:git:*' unstagedstr ' %F{red}●%f'

# Run vcs_info before every prompt
add-zsh-hook precmd vcs_info

setopt prompt_subst
PROMPT='%F{6}▶%f %F{6}%1/%f${vcs_info_msg_0_} » '
