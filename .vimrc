" Install vim-plug if not found
if empty(glob('~/.vim/autoload/plug.vim'))
  silent !curl -fLo ~/.vim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
endif

" Run PlugInstall if there are missing plugins
autocmd VimEnter * if len(filter(values(g:plugs), '!isdirectory(v:val.dir)'))
  \| PlugInstall --sync | source $MYVIMRC
\| endif

call plug#begin()
Plug 'ghifarit53/tokyonight-vim'
Plug 'sheerun/vim-polyglot'
call plug#end()

set termguicolors
set rtp+=~/GitClone/tokyonight.nvim/extras/vim
colorscheme slate


" let g:tokyonight_style = 'storm' " available: night, storm
" let g:tokyonight_enable_italic = 1

" colorscheme tokyonight

set number
set shiftwidth=4
"let &t_EI = "\e[1 q"
"let &t_SI = "\e[5 q"
set cindent
set autoindent
set smartindent

set textwidth=0
set wrapmargin=0
set wrap
set linebreak " (optional - breaks by word rather than character)
"set clipboard+=unnamedplus " system clipboard functionality
vnoremap y "+y
nnoremap p "+p

" DEPRECATED AUTO CLOSE BRACES FUNCTION.
"function PreviousCharacter() abort
"    return matchstr(getline('.'), '.\%'.col('.').'c')
"endfunction
"
"function CurrentCharacter() abort
"    return matchstr(getline('.'), '\%'.col('.').'c.')
"endfunction
"
"function CursorIsBetweenBrackets(bracketSets = ["{}"])
"    let prev = PreviousCharacter()
"    let curr = CurrentCharacter()
"
"    for str in a:bracketSets
"        if prev . curr == str
"            return 1
"        endif
"    endfor
"    return 0
"endfunction
"
"inoremap <silent><expr> <cr> CursorIsBetweenBrackets() ? "\<c-g>u\<cr>\<Up>\<End>\<cr>" : "\<c-g>u\<cr>"
