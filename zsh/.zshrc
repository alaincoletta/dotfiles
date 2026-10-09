# ~/.zshrc — shared across machines via ~/dotfiles (github.com/alaincoletta/dotfiles).
# Machine-specific tools are guarded with [ -x ] / command -v so the same file works everywhere.

# Homebrew (Apple Silicon)
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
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

# nvm (Homebrew). Note: `nvm install node` on every shell start is slow; it only runs when nvm exists.
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
if command -v nvm >/dev/null 2>&1; then
  nvm install --silent node >/dev/null 2>&1
  nvm alias default node >/dev/null 2>&1
  nvm use --silent node >/dev/null 2>&1
fi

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
