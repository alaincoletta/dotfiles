#!/usr/bin/env bash
# Install/refresh the dotfiles on this machine. Idempotent — safe to re-run after `git pull`.
#   1. Homebrew tools from Brewfile (if brew is present)
#   2. oh-my-zsh (if missing)
#   3. symlinks  ~/.zshrc ~/.zprofile ~/.zshenv ~/.vimrc ~/.vim/autoload/plug.vim
#                ~/.config/nvim/init.vim ~/.config/ghostty/config
#      (existing real files are kept as <file>.pre-dotfiles)
#   4. vim-plug plugins (headless PlugInstall)
#   5. xterm-ghostty terminfo (so ssh from Ghostty works on this host)
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PATH="/opt/homebrew/bin:$PATH"

link() {  # link <repo-relative-src> <absolute-dest>
  local src="$DIR/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then return; fi
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then mv "$dst" "$dst.pre-dotfiles"; echo "  kept old $dst -> $dst.pre-dotfiles"; fi
  ln -sfn "$src" "$dst"; echo "  linked $dst"
}

echo "== brew bundle"
if command -v brew >/dev/null; then brew bundle --no-upgrade --quiet --file "$DIR/Brewfile" || true; else echo "  (no Homebrew, skipped)"; fi

echo "== oh-my-zsh"
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else echo "  present"; fi

echo "== symlinks"
link zsh/.zshrc            "$HOME/.zshrc"
link zsh/.zprofile         "$HOME/.zprofile"
link zsh/.zshenv           "$HOME/.zshenv"
link vim/.vimrc            "$HOME/.vimrc"
link vim/autoload/plug.vim "$HOME/.vim/autoload/plug.vim"
link nvim/init.vim         "$HOME/.config/nvim/init.vim"
link ghostty/config        "$HOME/.config/ghostty/config"
link bin/code-sync         "$HOME/.local/bin/code-sync"
link bin/pi-link-workers   "$HOME/.local/bin/pi-link-workers"
# ~/.vim/.vimrc was the old location; ~/.vimrc is now the real file.
[ -f "$HOME/.vim/.vimrc" ] && [ ! -L "$HOME/.vim/.vimrc" ] && mv "$HOME/.vim/.vimrc" "$HOME/.vim/.vimrc.pre-dotfiles" && echo "  moved old ~/.vim/.vimrc aside"

echo "== vim plugins"
if command -v vim >/dev/null; then
  vim -es -u "$HOME/.vimrc" -i NONE -c "PlugInstall --sync" -c "qa" >/dev/null 2>&1 || true
  echo "  $(ls "$HOME/.vim/plugged" 2>/dev/null | wc -l | tr -d ' ') plugins in ~/.vim/plugged"
fi

echo "== terminfo"
if ! infocmp xterm-ghostty >/dev/null 2>&1; then tic -x -o "$HOME/.terminfo" "$DIR/terminfo/xterm-ghostty.ti" 2>/dev/null && echo "  installed xterm-ghostty"; else echo "  xterm-ghostty present"; fi

echo "done. Open a new shell (or: exec zsh)."
