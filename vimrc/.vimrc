:colorscheme catppuccin

" Options
" Line numbers
set number
set relativenumber

" Indentation
set tabstop=4
set shiftwidth=4
set expandtab
set autoindent

" Search
set ignorecase
set smartcase
set hlsearch
set incsearch

" Splits
set splitright
set splitbelow

" Clipboard
set clipboard=unnamedplus

" better search
set wildmenu
set wildmode=longest:full,full

" Case-insensitive command-line completion
set wildignorecase


" Netrw configuration
let g:netrw_banner = 0         " Hide the giant top help banner (toggle with 'I')
let g:netrw_liststyle = 3      " Tree view (0 = thin, 1 = long, 3 = tree)
let g:netrw_browse_split = 0   " Open files in the current window
let g:netrw_altv = 1           " Open vertical splits to the right
let g:netrw_winsize = 25       " Set split width to 25% when using :Lex

" Keybinds
" Set Space as the leader key
let mapleader = " "
let maplocalleader = " "

nnoremap - <CMD>Lexplore<CR>

nnoremap <Leader>nh :nohlsearch<CR>

nnoremap <C-h> <C-w><C-h>
nnoremap <C-j> <C-w><C-j>
nnoremap <C-k> <C-w><C-k>
nnoremap <C-l> <C-w><C-l>

tnoremap <Esc><Esc> <C-\><C-n>

"nnoremap <Tab> :tabNext<CR>
"nnoremap <S-Tab> :tabprevious<CR>
"nnoremap <Leader>tc :tabclose<CR>

" Auto-pairing (no plugin)
inoremap ( ()<left>
inoremap [ []<left>
inoremap { {}<left>
inoremap " ""<left>
inoremap ' ''<left>
inoremap ` ``<left>
