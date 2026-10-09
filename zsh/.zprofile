# ~/.zprofile — login shells. Shared via ~/dotfiles.
export PATH="$PATH:$HOME/.local/bin"
[ -d "$HOME/.local/share/solana/install/active_release/bin" ] && export PATH="$HOME/.local/share/solana/install/active_release/bin:$PATH"
[ -f "$HOME/.config/secrets/pi-env.zsh" ] && source "$HOME/.config/secrets/pi-env.zsh"
