" ==========================================
" GIZCEBERG THEME
" Iceberg Custom (Dark, inspired by iceberg.vim)
" ==========================================
hi clear
if exists('syntax_on')
  syntax reset
endif

set background=dark
let g:colors_name = 'gizceberg'

" Base editor UI
hi Normal       guifg=#c6c8d1 guibg=#161821 ctermfg=252 ctermbg=234
hi NormalFloat  guifg=#c6c8d1 guibg=#1e2132 ctermfg=252 ctermbg=235
hi LineNr       guifg=#444b71 guibg=NONE    ctermfg=238 ctermbg=NONE
hi CursorLineNr guifg=#c6c8d1 guibg=NONE    ctermfg=252 ctermbg=NONE gui=bold cterm=bold
hi CursorLine   guifg=NONE    guibg=#1e2132 ctermfg=NONE ctermbg=235 cterm=NONE
hi CursorColumn guifg=NONE    guibg=#1a1d2b ctermfg=NONE ctermbg=234 cterm=NONE
hi ColorColumn  guifg=NONE    guibg=#1e2132 ctermfg=NONE ctermbg=235
hi SignColumn   guifg=#6b7089 guibg=NONE    ctermfg=242 ctermbg=NONE

" Splits, statusline & popups
hi VertSplit    guifg=#1e2132 guibg=#1e2132 ctermfg=235 ctermbg=235
hi StatusLine   guifg=#c6c8d1 guibg=#1e2132 ctermfg=252 ctermbg=235 cterm=NONE
hi StatusLineNC guifg=#6b7089 guibg=#161821 ctermfg=242 ctermbg=234 cterm=NONE
hi Pmenu        guifg=#c6c8d1 guibg=#1e2132 ctermfg=252 ctermbg=235
hi PmenuSel     guifg=#161821 guibg=#84a0c6 ctermfg=234 ctermbg=110 gui=bold cterm=bold
hi WildMenu     guifg=#161821 guibg=#89b8c2 ctermfg=234 ctermbg=109 gui=bold cterm=bold

" Search & visual selection
hi Visual       guifg=NONE    guibg=#272c42 ctermfg=NONE ctermbg=237
hi Search       guifg=#161821 guibg=#e2a478 ctermfg=234 ctermbg=216 gui=bold cterm=bold
hi IncSearch    guifg=#161821 guibg=#89b8c2 ctermfg=234 ctermbg=109 gui=bold cterm=bold
hi MatchParen   guifg=#e2a478 guibg=#272c42 ctermfg=216 ctermbg=237 gui=bold cterm=bold

" Syntax groups
hi Comment      guifg=#6b7089 guibg=NONE    ctermfg=242 ctermbg=NONE gui=italic cterm=italic
hi Constant     guifg=#a093c7 guibg=NONE    ctermfg=146 ctermbg=NONE
hi String       guifg=#b4be82 guibg=NONE    ctermfg=143 ctermbg=NONE
hi Character    guifg=#b4be82 guibg=NONE    ctermfg=143 ctermbg=NONE
hi Number       guifg=#e2a478 guibg=NONE    ctermfg=216 ctermbg=NONE
hi Boolean      guifg=#e2a478 guibg=NONE    ctermfg=216 ctermbg=NONE
hi Float        guifg=#e2a478 guibg=NONE    ctermfg=216 ctermbg=NONE

hi Identifier   guifg=#c6c8d1 guibg=NONE    ctermfg=252 ctermbg=NONE
hi Function     guifg=#89b8c2 guibg=NONE    ctermfg=109 ctermbg=NONE
hi Statement    guifg=#84a0c6 guibg=NONE    ctermfg=110 ctermbg=NONE gui=NONE cterm=NONE
hi Conditional  guifg=#84a0c6 guibg=NONE    ctermfg=110 ctermbg=NONE
hi Repeat       guifg=#84a0c6 guibg=NONE    ctermfg=110 ctermbg=NONE
hi Operator     guifg=#84a0c6 guibg=NONE    ctermfg=110 ctermbg=NONE
hi Keyword      guifg=#84a0c6 guibg=NONE    ctermfg=110 ctermbg=NONE
hi PreProc      guifg=#89b8c2 guibg=NONE    ctermfg=109 ctermbg=NONE
hi Type         guifg=#89b8c2 guibg=NONE    ctermfg=109 ctermbg=NONE
hi Special      guifg=#84a0c6 guibg=NONE    ctermfg=110 ctermbg=NONE
hi Underlined   guifg=#89b8c2 guibg=NONE    ctermfg=109 ctermbg=NONE gui=underline cterm=underline

" Diagnostics & diffs
hi Error        guifg=#e27878 guibg=NONE    ctermfg=203 ctermbg=NONE gui=bold cterm=bold
hi ErrorMsg     guifg=#e27878 guibg=NONE    ctermfg=203 ctermbg=NONE
hi WarningMsg   guifg=#e2a478 guibg=NONE    ctermfg=216 ctermbg=NONE
hi Todo         guifg=#e2a478 guibg=NONE    ctermfg=216 ctermbg=NONE gui=bold cterm=bold
hi DiffAdd      guifg=#b4be82 guibg=#1e2822 ctermfg=143 ctermbg=22
hi DiffChange   guifg=#89b8c2 guibg=#1a2430 ctermfg=109 ctermbg=17
hi DiffDelete   guifg=#e27878 guibg=#2d1b20 ctermfg=203 ctermbg=52
hi DiffText     guifg=#161821 guibg=#89b8c2 ctermfg=234 ctermbg=109

" Manual powerline User1..User5 groups
hi User1        guifg=#161821 guibg=#84a0c6 ctermfg=234 ctermbg=110 gui=bold cterm=bold
hi User2        guifg=#c6c8d1 guibg=#1e2132 ctermfg=252 ctermbg=235
hi User3        guifg=#b4be82 guibg=#161821 ctermfg=143 ctermbg=234
hi User4        guifg=#e2a478 guibg=#1e2132 ctermfg=216 ctermbg=235
hi User5        guifg=#161821 guibg=#89b8c2 ctermfg=234 ctermbg=109 gui=bold cterm=bold
