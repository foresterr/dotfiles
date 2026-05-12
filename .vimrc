set nocompatible
filetype plugin on
filetype plugin indent on
syntax on
set secure

" built-in plugins
packadd! comment
packadd! nohlsearch
packadd! matchit
packadd! hlyank

" Plug plugin manager
call plug#begin()
Plug 'tpope/vim-sensible'
Plug 'tpope/vim-vinegar'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'sheerun/vim-polyglot'
Plug 'tmsvg/pear-tree'
Plug 'dense-analysis/ale'
" Plug 'preservim/nerdtree'
Plug 'vim-airline/vim-airline'
Plug 'bling/vim-bufferline'
" Plug 'fholgado/minibufexpl.vim'
Plug 'qpkorr/vim-bufkill'
" Plug 'preservim/nerdcommenter'
Plug 'MarcWeber/vim-addon-local-vimrc'
" Plug 'mcchrish/nnn.vim'
Plug 'bluz71/vim-moonfly-colors', { 'as': 'moonfly' }
Plug 'bluz71/vim-nightfly-colors', { 'as': 'nightfly' }
call plug#end()

" plugin options
let g:pear_tree_repeatable_expand=0
let g:pear_tree_smart_openers = 1
let g:pear_tree_smart_closers = 1
let g:pear_tree_smart_backspace = 1
" let g:c_syntax_for_h = 1
let g:ale_c_cc_executable='clang'
let g:ale_c_cc_options='-fsyntax-only -std=c99 -Wall -Wextra -Wpedantic'
let g:ale_python_flake8_options = '--max-line-length 89'
let g:ale_fixers = {'*': ['remove_trailing_lines', 'trim_whitespace']}
let g:ale_fix_on_save = 1
let g:bufferline_echo = 0
let g:bufferline_rotate = 1
let g:bufferline_fixed_index = -1
let g:bufferline_fname_mod = ':t:s?^$?[No Name]?'
let g:airline#extensions#bufferline#enabled = 1
let g:airline#extensions#ale#enabled = 1
"let g:airline_powerline_fonts = 1
let g:local_vimrc = {'names':['.local-vimrc']}
" let g:nnn#set_default_mappings = 0
" let g:nnn#layout = { 'left': '~20%' }
" let g:nnn#action = {
      \ '<c-r>': 'r' }

" Set custom commands
" command NN NnnPicker %:p:h
" command NNN NnnExplorer
command RE Rexplore

" Set custom mappings
nnoremap <Enter> o<ESC>

" showmode is somewhat redundant with airline
set noshowmode

" 'programming editor' options
set number
set cursorline cursorcolumn colorcolumn=89
set tabstop=2 softtabstop=2 shiftwidth=2 expandtab
set cindent

" folding options
set foldmethod=syntax
set foldenable
set foldlevel=99
set foldlevelstart=99

" diff options
set diffopt=vertical,inline:char,closeoff

" hex editor
" vim -b : edit binary using xxd-format!
augroup Binary
  autocmd!
  autocmd BufReadPre  *.bin,*.elf set binary
  autocmd BufReadPost *.bin,*.elf
        \ if &binary
        \ |   execute "silent %!xxd -c 16"
        \ |   set filetype=xxd
        \ |   redraw
        \ | endif
  autocmd BufWritePre *.bin,*.elf
        \ if &binary
        \ |   let s:view = winsaveview()
        \ |   execute "silent %!xxd -r -c 16"
        \ | endif
  autocmd BufWritePost *.bin,*.elf
        \ if &binary
        \ |   execute "silent %!xxd -c 16"
        \ |   set nomodified
        \ |   call winrestview(s:view)
        \ |   redraw
        \ | endif
augroup END

function! NeatFoldText()
  let fold_indent = indent(v:foldstart)
  let line = (fold_indent?' ':'') . substitute(getline(v:foldstart), '^\s*"\?\s*\|\s*"\?\s*{{' . '{\d*\s*', '', 'g') . ' '
  let lines_count = v:foldend - v:foldstart + 1
  let lines_count_text = '| ' . printf("%10s", lines_count . ' lines') . ' |'
  let foldchar = matchstr(&fillchars, 'fold:\zs.')
  let foldtextstart = strpart((fold_indent?'+':'') . repeat(foldchar, fold_indent-2) . line, 0, (winwidth(0)*2)/3)
  "let foldtextstart = strpart(line, 0, (winwidth(0)*2)/3)
  let foldtextend = lines_count_text . repeat(foldchar, 8)
  let foldtextlength = strlen(substitute(foldtextstart . foldtextend, '.', 'x', 'g')) + &foldcolumn
  return foldtextstart . repeat(foldchar, winwidth(0)-foldtextlength) . foldtextend
endfunction
set foldtext=NeatFoldText()

" search options
set hlsearch incsearch ignorecase

" white character display - toggle with :set list when needed
set nolist
set listchars=nbsp:•,tab:»»,trail:·,eol:¶,precedes:←,extends:→

" simplifies jumping between unsaved buffers
set hidden

" hehe
set mouse=a

colorscheme moonfly
" colorscheme habamax

if &term =~ "xterm\\|tmux"
  " insert mode cursor
  let &t_SI = "\<esc>]12;green\x7\<esc>[5 q"
  " normal mode cursor
  let &t_EI = "\<esc>]12;green\x7\<esc>[1 q"
  " replace mode cursor
  let &t_SR = "\<esc>]12;green\x7\<esc>[3 q"
  " forces vim to apply cursor settings at start
  autocmd VimEnter * normal! :startinsert :stopinsert
endif

" open new empty files in indent mode
" autocmd BufNewFile * startinsert
" turn off annoying bells
set belloff=all
" use space to control folding
nnoremap <space> za

" GUI options
set guifont=Iosevka\ Term\ 12
set guioptions-=m
set guioptions-=T
