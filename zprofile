## Login shell setup: PATH

typeset -U path PATH

# Homebrew
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi
if [[ -x $HOME/local/bin/brew ]]; then
    eval "$($HOME/local/bin/brew shellenv zsh)"
fi

# Local bin: pipx, etc.
path=("$HOME/.local/bin" $path)

# TinyTeX
path=("$HOME/Library/TinyTex/bin/universal-darwin" $path)

# Rust
# [[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"
