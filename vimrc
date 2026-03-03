syntax on
colorscheme catppuccin

set encoding=utf-8
set fileencoding=utf-8

set number

set tabstop=4
set softtabstop=4
set expandtab
set shiftwidth=4
set autoindent
set smartindent
filetype plugin indent on

set showmode
set wildmenu

set incsearch
set ignorecase
set smartcase

set autowrite
set autoread
set nobackup
set nowritebackup
set noswapfile

set showmatch

if has('win32') || has('win64')
    set clipboard=unnamed
else
    set clipboard=unnamedplus
endif

let mapleader=";"
nnoremap <leader>g gg=G

" $HOME/vimfiles/pack/foo/start/
" ~/.vim/pack/foo/start/
import autoload "autopair.vim"
