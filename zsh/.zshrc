# ~/.zshrc — shared across machines via ~/dotfiles (github.com/alaincoletta/dotfiles).
# Machine-specific tools are guarded with [ -x ] / command -v so the same file works everywhere.

# Homebrew (Apple Silicon) — static to avoid spawning brew on every shell
if [ -d /opt/homebrew ]; then
  export HOMEBREW_PREFIX="/opt/homebrew"
  export HOMEBREW_CELLAR="/opt/homebrew/Cellar"
  export HOMEBREW_REPOSITORY="/opt/homebrew"
  export PATH="/opt/homebrew/bin:/opt/homebrew/sbin${PATH+:$PATH}"
  export MANPATH="/opt/homebrew/share/man${MANPATH+:$MANPATH}:"
  export INFOPATH="/opt/homebrew/share/info:${INFOPATH:-}"
fi

# ---- oh-my-zsh ---------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git fzf gh iterm2 macos pip python vscode)
[ -f "$ZSH/oh-my-zsh.sh" ] && source "$ZSH/oh-my-zsh.sh"

# ---- aliases & shortcuts ---------------------------------------------------
hash -d Z=~/Code
alias ls="ls -hltr --color"
alias cl="clear"
alias python="python3"
alias bf="brainfile"
alias bfl="brainfile list"
alias bfa="brainfile add"
alias bfm="brainfile move"

# ---- tools (only if installed) -----------------------------------------------
command -v fzf >/dev/null && source <(fzf --zsh)
command -v mise >/dev/null && eval "$(mise activate zsh)"
command -v direnv >/dev/null && eval "$(direnv hook zsh)"

# NVM — lazy-load so it doesn't run (or hit the network) on every shell open.
# nvm/node/npm/npx/yarn are stubs; real NVM loads on first use.
export NVM_DIR="$HOME/.nvm"
_load_nvm() {
  unset -f nvm node npm npx yarn
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && source "/opt/homebrew/opt/nvm/nvm.sh"
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && source "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
}
for _nvm_cmd in nvm node npm npx yarn; do
  # shellcheck disable=SC2139
  eval "${_nvm_cmd}() { _load_nvm; command ${_nvm_cmd} \"\$@\"; }"
done
unset _nvm_cmd

# ---- PATH --------------------------------------------------------------------
export PATH="$HOME/.local/bin:$PATH"
[ -d "$HOME/.cargo/bin" ] && export PATH="$HOME/.cargo/bin:$PATH"
[ -d "$HOME/.local/share/solana/install/active_release/bin" ] && export PATH="$HOME/.local/share/solana/install/active_release/bin:$PATH"
[ -d "$HOME/.yarn/bin" ] && export PATH="$HOME/.yarn/bin:$HOME/.config/yarn/global/node_modules/.bin:$PATH"
[ -d "$HOME/.antigravity/antigravity/bin" ] && export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
export BUN_INSTALL="$HOME/Library/Application Support/reflex/bun"
[ -d "$BUN_INSTALL/bin" ] && export PATH="$BUN_INSTALL/bin:$PATH"
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) [ -d "$PNPM_HOME" ] && export PATH="$PNPM_HOME:$PATH" ;;
esac

# ---- secrets (never in git) ----------------------------------------------------
[ -f "$HOME/.config/secrets/pi-env.zsh" ] && source "$HOME/.config/secrets/pi-env.zsh"

# ---- tmux ----------------------------------------------------------------------
# Keep tmux's socket in a consistent location (tmux-restore-on-login uses the same).
export TMUX_TMPDIR=/tmp
