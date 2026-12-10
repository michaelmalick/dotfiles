"" Vim config file

set nocompatible
filetype plugin indent on
syntax on


"" base ----------------------------------------------------
set autoindent
set autoread
set backspace=indent,eol,start
set belloff=all
set clipboard+=unnamed  " macOS system clipboard
set comments+=fb:•
set commentstring=
set complete-=i
set completeopt=menu,popup
set define=
set diffopt+=linematch:40
set display=lastline
set encoding=utf-8
set expandtab
set fileformats=unix,dos,mac
set fillchars=vert:│,fold:\ ,foldsep:│
set foldlevel=10
set formatoptions=tcqj
set hidden
set history=10000
set hlsearch
set ignorecase
set include=
set incsearch
set langnoremap
set list
set linebreak
set listchars=trail:·,tab:»·,nbsp:ϟ
set maxsearchcount=999
set mouse=nvi
set mousemodel=popup_setpos
set noerrorbells
set nojoinspaces
set nolangremap
set noshelltemp
set noshowmode
set nostartofline
set nrformats=bin,hex
set path=.,,
set previewheight=20
set smartcase
set sessionoptions+=unix,slash sessionoptions-=options
set shortmess+=CF shortmess-=S
set shiftwidth=4
set sidescroll=1
set signcolumn=yes
set smarttab
set softtabstop=4
set spellcapcheck=''
set splitright
set splitbelow
set spelllang=en_us
set switchbuf=uselast
set tabpagemax=50
set tabstop=4
set tags=./tags;,tags
set textwidth=80
set ttimeout ttimeoutlen=50
set ttyfast
set undofile
set updatetime=250
set viminfo+=!
set viewoptions+=unix,slash viewoptions-=options
set virtualedit=block
set wildignorecase
set wildoptions=pum,tagfile

"" built-in packages
silent! packadd! comment
silent! packadd! editorconfig
silent! packadd! hlyank
silent! packadd! matchit

"" Terminal cursor shape
let &t_SI = "\e[6 q"
let &t_SR = "\e[4 q"
let &t_EI = "\e[2 q"

"" GUI
if has('gui_running')
    set guioptions-=r guioptions-=R guioptions-=l guioptions-=L
    set guifont=JetBrainsMonoNFM-ExtraLight:h13
    " set guifont=FiraCodeNF-Light:h13
    if has('mac') || has('macunix')
        set macligatures
        set macthinstrokes
    endif
endif


"" state ---------------------------------------------------
let s:state = expand('~/.vim')
for s:dir in ['swap', 'backup', 'undo', 'view', 'spell']
  call mkdir(s:state . '/' . s:dir, 'p', 0700)
endfor

let &directory   = s:state . '/swap//'
let &backupdir   = s:state . '/backup//'
let &undodir     = s:state . '/undo//'
let &viewdir     = s:state . '/view'
let &viminfofile = s:state . '/viminfo'
let &spellfile   = s:state . '/spell/en.utf-8.add'
let g:netrw_home = s:state

set noswapfile
set undofile


"" mappings ------------------------------------------------
map Y y$
nnoremap j gj
nnoremap k gk

map <C-h> <C-w>h
map <C-j> <C-w>j
map <C-k> <C-w>k
map <C-l> <C-w>l

tnoremap <C-h> <C-w>h
tnoremap <C-j> <C-w>j
tnoremap <C-k> <C-w>k
tnoremap <C-l> <C-w>l

let mapleader = ' '
let maplocalleader = '\'

nnoremap <BS> <C-^>
nnoremap <silent> gh :nohlsearch<CR>
inoremap <silent> <C-]> <C-r>=repeat('-', 61-virtcol('.'))<CR>
inoremap <silent> <C-\> <C-r>=repeat('-', 81-virtcol('.'))<CR>

nnoremap <silent> <leader>1 :edit ~/.notes.md<CR>
nnoremap <silent> <leader>0 :exe 'edit' $MYVIMRC<CR>

"" fold text objects
xnoremap <silent> az :<C-U> normal! [zV]z<CR>
xnoremap <silent> iz :<C-U> normal! [zjV]zk<CR>
onoremap <silent> az :<C-U> normal! [zV]z<CR>
onoremap <silent> iz :<C-U> normal! [zjV]zk<CR>


"" vim-plug ------------------------------------------------
call plug#begin(s:state . '/plugged')
    Plug 'tpope/vim-fugitive'
    Plug 'tpope/vim-unimpaired'
    Plug 'tpope/vim-eunuch'
    Plug 'junegunn/gv.vim'
    Plug 'junegunn/fzf.vim'
    Plug 'justinmk/vim-dirvish'
    Plug 'justinmk/vim-sneak'
    Plug 'chrisbra/Colorizer'
    Plug 'airblade/vim-gitgutter'
    Plug 'msanders/snipmate.vim'
    Plug 'markonm/traces.vim'
    Plug 'aymericbeaumet/vim-symlink'
    Plug 'yegappan/lsp'
    Plug '~/Documents/compute/vim/vim-solar'
    Plug '~/Documents/compute/vim/vim-rebel'
call plug#end()

let g:dirvish_mode = ':sort ,^.*[\/],'

map f <Plug>Sneak_f
map F <Plug>Sneak_F
map t <Plug>Sneak_t
map T <Plug>Sneak_T

nnoremap <silent> <leader>gg :Gtabedit :<CR>
nnoremap <silent> <leader>gs :Gclog! -g stash<CR>
nnoremap <silent> <leader>gD :Gtdiff<CR>
command! Gtdiff tabedit %|Gdiff

nnoremap <silent> <leader>gl :GV --all<CR>

let g:snippets_dir = '~/Documents/compute/vim/vim-snips/snips'
command! SnippetEdit :exe 'edit' g:snippets_dir
command! SnippetReload :call ReloadAllSnippets()

set rtp+=/opt/homebrew/opt/fzf
set rtp+=~/local/opt/fzf
let g:fzf_layout = {'window': {'width': 0.7, 'height': 0.4}}

nnoremap <leader><leader> <cmd>Files<CR>
nnoremap <silent> gof <cmd>Files<CR>
nnoremap <silent> gob <cmd>Buffers<CR>
nnoremap <silent> goo <cmd>History<CR>
nnoremap <silent> gol <cmd>BLines<CR>
nnoremap <silent> goj <cmd>Jumps<CR>
nnoremap <silent> gog <cmd>RG<CR>
nnoremap <silent> goh <cmd>Helptags<CR>
nnoremap <silent> goc <cmd>BCommits<CR>
nnoremap <silent> goC <cmd>Commits<CR>
nnoremap <silent> go/ <cmd>History/<CR>
nnoremap <silent> go; <cmd>History:<CR>
nnoremap <silent> gou <cmd>Changes<CR>

xmap gl  <Plug>RebelSend
nmap gl  <Plug>RebelSend
nmap gll <Plug>RebelSend_
nnoremap <leader>ma :Rebel attach<Space>
nnoremap <leader>ms :%Rebel send ++source ++noformat<CR>
nnoremap <leader>mi :Rebel inspect<Space>
xnoremap <leader>mi :Rebel inspect<Space>
nnoremap <silent> <leader>ml :<C-U>Rebel send source("load.R")<CR>


"" colors --------------------------------------------------
" Needs to come after vim-plug
set termguicolors
set bg=light
silent! colorscheme solar


"" statusline ----------------------------------------------
set laststatus=2                               " Always show status line
set statusline=                                " Initialize empty status line
set statusline+=\ %n\                          " Buffer number
set statusline+=\ %f\                          " File name
set statusline+=%m                             " Modified flag
set statusline+=%r                             " Read only flag
set statusline+=%h                             " Help flag
set statusline+=%w                             " Preview window flag
set statusline+=%=                             " Switch to right side
set statusline +=\ %{&ff}\                     " File format
let &stl .= ' %{&fenc !=# "" ? &fenc : &enc} ' " File encoding
set statusline+=\ %3l:%-2c                     " Current line:column
set statusline+=\ \ %L                         " Total lines
set statusline+=\ \ %P\                        " Percentage of file showing


"" abbreviations -------------------------------------------
iabbrev adn and
iabbrev recieve receive
iabbrev recieved received
iabbrev beleive believe
iabbrev occurence occurrence
iabbrev occured occurred
iabbrev occuring occurring
iabbrev Oncor Oncorhynchus
iabbrev seperate separate
iabbrev seperated separated


"" folding -------------------------------------------------
function! MJM_fold_expr() abort
    if &ft == 'vim'
        let pattern = '^".*-\{4}$'
    endif
    if &ft == 'lua'
        let pattern = '^--.*-\{4}$'
    endif
    if &ft == 'r' || &ft == 'julia' || &ft == 'python'
        let pattern = '^#.*-\{4}$'
    endif
    let h1 = matchstr(getline(v:lnum), pattern)
    if empty(h1)
        return "="
    elseif !empty(h1)
        return ">1"
    endif
endfunction

augroup mjm_fold
    autocmd!
    au FileType vim,lua,r,julia,python setlocal foldmethod=expr
    au FileType vim,lua,r,julia,python setlocal foldexpr=MJM_fold_expr()
augroup END


"" grep ----------------------------------------------------
if executable("rg")
    set grepprg=rg\ --vimgrep\ --no-heading
    set grepformat=%f:%l:%c:%m,%f:%l:%m
endif

"" Search for word under cursor
command! Grepw  execute 'silent grep! ' . expand("<cword>") | copen
nnoremap <silent> <leader>* :Grepw<CR>


"" linters -------------------------------------------------
function! s:check(cmd, flags, efm, ...) abort
    if !executable(a:cmd)
        echohl ErrorMsg | echo a:cmd . ' not found' | echohl None
        return
    endif

    let l:flags = copy(a:flags)
    let l:paths = []
    for l:arg in a:000
        if l:arg =~# '^-'
            call add(l:flags, l:arg)
        else
            call extend(l:paths, expand(l:arg, 0, 1))
        endif
    endfor

    let l:local = empty(l:paths)
    if l:local
        if empty(expand('%'))
            echohl ErrorMsg | echo 'Buffer has no file name' | echohl None
            return
        endif
        silent update
        let l:paths = [expand('%')]
    endif

    let l:fullcmd = join([a:cmd, 'check'] + l:flags
        \ + ['--output-format', 'concise']
        \ + map(copy(l:paths), 'shellescape(v:val)'))

    let l:spec = {
        \ 'title': l:fullcmd,
        \ 'lines': systemlist('NO_COLOR=1 ' . l:fullcmd),
        \ 'efm': a:efm . ',%-G%.%#',
        \ }

    checktime

    if l:local
        call setloclist(0, [], ' ', l:spec)
        lwindow
        silent! lfirst
    else
        call setqflist([], ' ', l:spec)
        cwindow
        silent! cfirst
    endif

    if empty(l:spec.lines) || (l:local ? empty(getloclist(0)) : empty(getqflist()))
        echo a:cmd . ': no issues'
    endif
endfunction

command! -nargs=* -complete=file Jarl call s:check('jarl', ['--allow-no-vcs'], '%f\ [%l:%c]\ %m', <f-args>)
command! -nargs=* -complete=file Ruff call s:check('ruff', [], '%f:%l:%c:\ %m', <f-args>)
command! -nargs=* -complete=file Ty   call s:check('ty', [], '%f:%l:%c:\ %m', <f-args>)


"" filetypes -----------------------------------------------
let g:markdown_fenced_languages = ['r', 'sh', 'vim', 'lua']
let g:r_indent_align_args = 0

augroup mjm_ft
    autocmd!
    au FileType gitcommit setlocal spell
    au FileType html,css setlocal shiftwidth=2 tabstop=2 softtabstop=2
    au FileType lua,javascript setlocal shiftwidth=2 tabstop=2 softtabstop=2

    au FileType qf setlocal nowrap
    au FileType qf setlocal cursorline
    au FileType qf nmap <silent><buffer> ! :cclose <bar> vert copen <bar> wincmd =<CR>

    au FileType qf nmap <silent><buffer> q :hide<CR>
    au FileType fugitive nmap <silent><buffer> q :hide<CR>
    au FileType help exe &readonly ? 'nmap <silent><buffer> q :hide<CR>' : ''
    au CmdwinEnter * nmap <silent><buffer> q :quit<CR>

    au FileType rmd setlocal spell spelllang=en_us
    au BufNewFile,BufRead *.rmd set ft=rmd.markdown
    au FileType rmd.markdown setlocal spell spelllang=en_us
    au BufNewFile,BufRead *.qmd setfiletype quarto
    au BufNewFile,BufRead *.stan setfiletype cpp

    au FileType r nnoremap <silent> <buffer> <leader>mf :!air format %<CR>
    au FileType r nnoremap <silent> <buffer> <leader>mF :!air format .<CR>
    au FileType r nnoremap <silent> <buffer> <leader>mc :Jarl %<CR>
    au FileType r nnoremap <silent> <buffer> <leader>mC :Jarl .<CR>

    au FileType python nnoremap <silent> <buffer> <leader>mf :!ruff format %<CR>
    au FileType python nnoremap <silent> <buffer> <leader>mF :!ruff format .<CR>
    au FileType python nnoremap <silent> <buffer> <leader>mc :Ruff %<CR>
    au FileType python nnoremap <silent> <buffer> <leader>mC :Ruff .<CR>
    au FileType python nnoremap <silent> <buffer> <leader>mt :Ty %<CR>
    au FileType python nnoremap <silent> <buffer> <leader>mT :Ty .<CR>
augroup END


"" lsp -----------------------------------------------------
let s:lsp_opts = {
    \ 'autoHighlightDiags': v:true,
    \ 'showDiagWithSign': v:true,
    \ 'showInlayHints': v:true,
    \ 'showSignature': v:false,
    \ 'showDiagWithVirtualText': v:true,
    \ 'highlightDiagInline': v:true,
    \ 'autoComplete': v:false,
    \ 'omniComplete': v:true,
    \ 'diagSignErrorText': '✘',
    \ 'diagSignWarningText': '▲',
    \ 'diagSignInfoText': 'ℹ',
    \ 'diagSignHintText': '⚑',
    \ 'diagVirtualTextAlign': 'below',
    \ 'incrementalSync': v:true,
    \ 'semanticHighlight': v:false,
    \ 'ignoreMissingServer': v:true,
    \ }

"" This R setup uses r_language_server with backend set
"" to jarl in .Rprofile so incremental updating occurs.
"" The jarl LSP (s:lsp_jarl) is then used for code actions.
let s:lsp_r = {
    \ 'name': 'r_language_server',
    \ 'filetype': ['r', 'rmd', 'quarto'],
    \ 'path': 'R',
    \ 'args': ['--no-echo', '-e', 'languageserver::run()'],
    \ 'rootSearch': ['.git/', 'jarl.toml', 'DESCRIPTION', '.Rproj'],
    \ 'features': {
    \     'diagnostics': v:true,
    \     'codeAction': v:true,
    \     'semanticTokens': v:false,
    \     'documentFormatting': v:false,
    \ },
    \ }

let s:lsp_jarl = {
    \ 'name': 'jarl',
    \ 'filetype': ['r', 'rmd'],
    \ 'path': 'jarl',
    \ 'args': ['server'],
    \ 'rootSearch': ['.git/', 'jarl.toml', 'DESCRIPTION', '.Rproj'],
    \ 'features': {
    \     'diagnostics': v:false,
    \     'codeAction': v:true,
    \     'hover': v:false,
    \ },
    \ }

let s:lsp_ruff = {
    \ 'name': 'ruff',
    \ 'filetype': ['python'],
    \ 'path': 'ruff',
    \ 'args': ['server'],
    \ 'rootSearch': ['.git/', 'pyproject.toml', 'requirements.txt'],
    \ 'features': {
    \     'diagnostics': v:true,
    \     'hover': v:false,
    \     'documentFormatting': v:false,
    \ },
    \ }

let s:lsp_ty = {
    \ 'name': 'ty',
    \ 'filetype': ['python'],
    \ 'path': 'ty',
    \ 'args': ['server'],
    \ 'rootSearch': ['.git/', 'pyproject.toml', 'requirements.txt'],
    \ 'features': {
    \     'diagnostics': v:true,
    \ },
    \ }

let s:lsp_servers = [s:lsp_r, s:lsp_jarl, s:lsp_ruff, s:lsp_ty]
command! DiagToggle LspInlayHints toggle | LspDiag highlight toggle | LspHighlightClear
command! DiagOff LspInlayHints disable | LspDiag highlight disable | LspHighlightClear
command! DiagOn LspInlayHints enable | LspDiag highlight enable

function! s:on_lsp_attach() abort
    nnoremap <silent> <buffer> [d <cmd>LspDiag prevWrap<CR>
    nnoremap <silent> <buffer> ]d <cmd>LspDiag nextWrap<CR>
    nnoremap <silent> <buffer> K <cmd>LspHover<CR>
    nnoremap <silent> <buffer> <leader>ld <cmd>LspGotoDefinition<CR>
    nnoremap <silent> <buffer> <leader>li <cmd>LspGotoImpl<CR>
    nnoremap <silent> <buffer> <leader>lr <cmd>LspRename<CR>
    nnoremap <silent> <buffer> <leader>lc <cmd>LspCodeAction<CR>
    xnoremap <silent> <buffer> <leader>lc <cmd>LspCodeAction<CR>
    nnoremap <silent> <buffer> <leader>ll <cmd>LspDiag current<CR>
    nnoremap <silent> <buffer> <leader>ls <cmd>LspDiag show<CR>
    inoremap <silent> <buffer> <C-s> <cmd>LspShowSignature<CR>
endfunction

augroup mjm_lsp
    autocmd!
    au User LspSetup call LspOptionsSet(s:lsp_opts)
    au User LspSetup call LspAddServer(s:lsp_servers)
    au User LspAttached call s:on_lsp_attach()
augroup END


"" commands + functions ------------------------------------

"" :CD
function! s:lcd(bang, path) abort
    "" :CD! will try to find the git root dir and set the working directory
    "" there, if it can't find a .git dir in the parent dirs then the dir of the
    "" current file is used
    if a:bang
        let l:new_lcd = <SID>get_git_root()
        if l:new_lcd == ''
            let l:new_lcd = expand('%:p:h')
        endif
    elseif !empty(a:path)
        let l:new_lcd = fnamemodify(a:path, ':p:h')
    else
        let l:new_lcd = expand('%:p:h')
    endif
    exe 'lcd' l:new_lcd
    echo 'Changed directory to: ' . l:new_lcd
endfunction
command! -bang -nargs=? -complete=file CD call <SID>lcd(<bang>0, <q-args>)


"" git root finder
function! s:get_git_root() abort
  let root = split(system('git rev-parse --show-toplevel'), '\n')[0]
  return v:shell_error ? '' : root
endfunction


"" :SyntaxEcho
function! s:syntax_echo() abort
    let l:s = synID(line('.'), col('.'), 1)
    echo synIDattr(l:s, 'name') . ' -> ' . synIDattr(synIDtrans(l:s), 'name')
endfunction
command! SyntaxEcho call <SID>syntax_echo()


"" :ToggleQuickfix
function! s:toggle_quickfix() abort
    "" https://goo.gl/7B9Dos
    let buffer_count_before = len(filter(
    \   range(1, bufnr('$')), 'buflisted(v:val)'))
    silent! cclose
    let buffer_count_after = len(filter(
    \   range(1, bufnr('$')), 'buflisted(v:val)'))
    if buffer_count_after == buffer_count_before
        execute 'silent! botright copen'
    endif
endfunction
command! ToggleQuickfix call <SID>toggle_quickfix()
nnoremap <silent> yoq :ToggleQuickfix<CR>


"" :ToggleLocation
function! s:toggle_location() abort
    let buffer_count_before = len(filter(
    \   range(1, bufnr('$')), 'buflisted(v:val)'))
    silent! lclose
    let buffer_count_after = len(filter(
    \   range(1, bufnr('$')), 'buflisted(v:val)'))
    if buffer_count_after == buffer_count_before
        execute 'silent! botright lopen'
    endif
endfunction
command! ToggleLocation call <SID>toggle_location()
nnoremap <silent> yok :ToggleLocation<CR>


"" :CleanText
function! s:clean_text() range abort
    exe (a:firstline) . "," . a:lastline . 's/”/"/ge'
    exe (a:firstline) . "," . a:lastline . 's/“/"/ge'
    exe (a:firstline) . "," . a:lastline . "s/‘/'/ge"
    exe (a:firstline) . "," . a:lastline . "s/’/'/ge"
    exe (a:firstline) . "," . a:lastline . 's/—/--/ge'
    exe (a:firstline) . "," . a:lastline . 's/→/->/ge'
endfunction
command! -range CleanText <line1>,<line2>call <SID>clean_text()


"" :StripWhitespace
function! s:strip_whitespace() abort
    let m = winsaveview()
    let _s=@/
    exe '%s/\s\+$//e'
    let @/=_s
    call winrestview(m)
endfunction
command! StripWhitespace call <SID>strip_whitespace()


"" :Scratch
function! s:scratch(...) abort
    enew
    file SCRATCH
    setlocal buftype=nofile
    setlocal noswapfile

    if a:0 > 0
        execute 'setlocal filetype=' . a:1
    endif
endfunction
command! -nargs=? Scratch call <SID>scratch(<f-args>)


"" :Pandoc
function! s:pandoc_run(ext) abort
    if executable('pandoc')
        let path1 = fnameescape(expand('%:p:r'))
        let path2 = fnameescape(expand('%:p'))
        let cmd = printf('!pandoc --citeproc -o %s.%s %s', path1, a:ext, path2)
        execute cmd
    else
        echohl WarningMsg
        echo 'Error: pandoc not found'
        echohl None
    endif
endfunction
command! -nargs=1 Pandoc call <SID>pandoc_run(<f-args>)


"" Testing -------------------------------------------------
augroup rebel_open
    autocmd!
    au FileType python nnoremap <buffer> <silent> <leader>mo
                \ :call rebel#open('python', 'python3', {'vertical': 1}) <Bar>
                \ wincmd p<CR>

    au FileType r nnoremap <buffer> <silent> <leader>mo
                \ :call rebel#open('arf', 'arf', {'vertical': 1}) <Bar>
                \ wincmd p<CR>
augroup END
nnoremap <silent> <leader>mq :exe 'bwipe!' g:rebel_target<CR>

let g:rebel_repls = {
            \ 'zsh': {
            \     'use_format': 1,
            \     'source': 'source %s',
            \     'inspect': '%s %s ',
            \     'formatters': [
            \         function('rebel#dedent'),
            \         function('rebel#bracketed_paste'),
            \     ],
            \ },
            \ 'r': {
            \     'use_source': 1,
            \     'source': 'source("%s", echo=TRUE, spaced=FALSE)',
            \     'inspect': '%s(%s)',
            \ },
            \ 'arf': {
            \     'use_format': 1,
            \     'source': 'source("%s")',
            \     'inspect': '%s(%s)',
            \     'formatters': [function('rebel#bracketed_paste')],
            \ },
            \ 'python': {
            \     'use_format': 1,
            \     'source': 'exec(open("%s").read())',
            \     'inspect': '%s(%s)',
            \     'formatters': [
            \         function('rebel#dedent'),
            \         function('rebel#bracketed_paste'),
            \         function('rebel#append_blank_if_multiline'),
            \     ],
            \ },
            \ 'python_basic': {
            \     'use_format': 1,
            \     'use_source': 1,
            \     'source': 'exec(open("%s").read())',
            \     'inspect': '%s(%s)',
            \     'formatters': [function('rebel#dedent')],
            \ },
            \ 'ipython': {
            \     'use_format': 1,
            \     'source': 'exec(open("%s").read())',
            \     'inspect': '%s(%s)',
            \     'formatters': [
            \         function('rebel#dedent'),
            \         function('rebel#bracketed_paste'),
            \         function('rebel#append_blank_if_indented'),
            \     ],
            \ },
            \ }
