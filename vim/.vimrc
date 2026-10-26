let mapleader = " "

" Enable syntax highlighting and filetype detection
filetype plugin indent on
syntax on

" vim-markdown: enable all highlighting features
let g:markdown_enable_folding = 1
let g:markdown_enable_spell_checking = 0
let g:markdown_syntax_conceal = 1  " Hide ** around bold, * around italic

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

" Markdown syntax highlighting with table support
Plug 'plasticboy/vim-markdown'
Plug 'vim-pandoc/vim-pandoc-syntax'  " Better markdown/table syntax

" Better markdown table alignment
Plug 'dhruvasagar/vim-table-mode'

" Gruvbox colorscheme (warm, contrasty)
Plug 'morhetz/gruvbox'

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

" Colors: Gruvbox colorscheme (warm, good contrast)
set background=dark
try
  colorscheme gruvbox
catch /^Vim\(\%((.*)\)\=:\)\=E185/
  colorscheme elflord  " Fallback if gruvbox not yet installed
endtry

" vim-table-mode: auto-enable for markdown
let g:table_mode_corner='|'
let g:table_mode_auto_align = 1

" vim-pandoc: better markdown table & list syntax
let g:pandoc#syntax#codeblocks#embeds#langs = ['bash', 'python', 'javascript', 'typescript']



" Folding: <leader>z* commands for easier fold manipulation.
nnoremap <leader>za za
nnoremap <leader>zo zo
nnoremap <leader>zc zc
nnoremap <leader>zR zR
nnoremap <leader>zM zM
nnoremap <leader>zj zj
nnoremap <leader>zk zk
