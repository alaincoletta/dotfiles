" Reuse the classic Vim setup (vim-plug plugins + ~/.vim/.vimrc) in Neovim.
set runtimepath^=~/.vim runtimepath+=~/.vim/after
let &packpath = &runtimepath
source ~/.vimrc
