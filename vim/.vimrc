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

" Colour schemes: gruvbox (default) and Catppuccin; see "Colors" below.
Plug 'morhetz/gruvbox'
Plug 'catppuccin/vim', { 'as': 'catppuccin' }

" Status line with mode, file, position (lightline; configured after "Colors")
Plug 'itchyny/lightline.vim'

" Explicit Ctrl-h/j/k/l mappings below instead of the plugin defaults.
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

" Colors: gruvbox by default. A machine can pick another scheme in ~/.vimrc.local
" (not in git), e.g. the M5:  let g:theme = 'catppuccin_mocha'
let g:theme = 'gruvbox'
if filereadable(expand('~/.vimrc.local'))
  execute 'source' fnameescape(expand('~/.vimrc.local'))
endif
set background=dark
if g:theme =~# '^catppuccin'
  " Catppuccin needs true colour. The t_8f/t_8b lines make that work in vim
  " inside tmux (TERM=tmux-256color); Neovim has no t_ options.
  if !has('nvim')
    let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
    let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  endif
  set termguicolors
endif
try
  execute 'colorscheme' g:theme
catch /^Vim\(\%((.*)\)\=:\)\=E185/
  colorscheme elflord  " Fallback if the scheme is not installed yet
endtry

" Status line: lightline in the same colours (Catppuccin ships a lightline scheme;
" gruvbox machines use the built-in 'wombat'). Rounded ends need a Nerd Font glyph,
" which Ghostty includes.
set noshowmode  " lightline already shows the mode
let g:lightline = {
  \ 'colorscheme': g:theme =~# '^catppuccin' ? g:theme : 'wombat',
  \ 'separator': { 'left': "\ue0b4", 'right': "\ue0b6" },
  \ }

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
