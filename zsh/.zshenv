# ~/.zshenv — every zsh, including non-interactive (ssh host 'cmd', mosh/Remux bootstrap, scripts).
# Keep it tiny: PATH + secrets only.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$HOME/.local/bin:$PATH"
[ -f "$HOME/.config/secrets/pi-env.zsh" ] && source "$HOME/.config/secrets/pi-env.zsh"
