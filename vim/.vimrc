let mapleader = " "

call plug#begin('~/.vim/plugged')

" List your plugins here
Plug 'tpope/vim-sensible'
Plug 'justinmk/vim-sneak'
Plug 'https://github.com/tpope/vim-surround'
Plug 'https://github.com/inkarkat/vim-ReplaceWithRegister'
Plug 'https://tpope.io/vim/commentary.git'
Plug 'wellle/targets.vim'
Plug 'easymotion/vim-easymotion'
Plug 'christoomey/vim-tmux-navigator'
Plug 'preservim/nerdtree'

" Fuzzy finder (vimscript, uses the Homebrew fzf binary)
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

" Richer TypeScript / TSX syntax highlighting
Plug 'HerringtonDarkholme/yats.vim'

" Explicit mappings below (pi's model selector moved from C-l to C-m).
let g:tmux_navigator_no_mappings = 1

call plug#end()

" Pane navigation: h/j/k/l across vim splits and tmux panes.
nnoremap <silent> <C-h> :<C-U>TmuxNavigateLeft<CR>
nnoremap <silent> <C-j> :<C-U>TmuxNavigateDown<CR>
nnoremap <silent> <C-k> :<C-U>TmuxNavigateUp<CR>
nnoremap <silent> <C-l> :<C-U>TmuxNavigateRight<CR>

" Sneak: in normal/visual/operator-pending mode, use s{char}{char} and S{char}{char}.
" Repeat with ; and reverse-repeat with ,.
let g:sneak#use_ic_scs = 1

" NERDTree: Ctrl-n toggles the tree, <leader>n reveals the current file in it.
nnoremap <C-n> :NERDTreeToggle<CR>
nnoremap <leader>n :NERDTreeFind<CR>

" fzf: <leader>ff find files, <leader>fs live grep (ripgrep), <leader>fb buffers.
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fs :Rg<CR>
nnoremap <leader>fb :Buffers<CR>
