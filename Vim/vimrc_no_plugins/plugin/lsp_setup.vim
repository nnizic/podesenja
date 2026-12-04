" ==========================================
" Lsp
" ==========================================

augroup lsp_user_setup
    autocmd!
    autocmd VimEnter * call s:SetupLsp()
augroup END

function! s:SetupLsp() abort
    if !exists('*LspAddServer') && !exists(':LspDiagCurrent')
        return
    endif

    let l:lsp_servers = []

    if executable('pyright-langserver')
        call add(l:lsp_servers, #{
                    \ name: 'pyright',
                    \ filetype: ['python'],
                    \ path: 'pyright-langserver',
                    \ args: ['--stdio']
                    \ })
    elseif executable('pyright')
        call add(l:lsp_servers, #{
                    \ name: 'pyright',
                    \ filetype: ['python'],
                    \ path: 'pyright',
                    \ args: ['--stdio']
                    \ })
    endif

    if executable('clangd')
        call add(l:lsp_servers, #{
                    \ name: 'clangd',
                    \ filetype: ['c', 'cpp'],
                    \ path: 'clangd'
                    \ })
    endif

    if executable('typescript-language-server')
        call add(l:lsp_servers, #{
                    \ name: 'tsls',
                    \ filetype: ['javascript', 'javascriptreact', 'typescript', 'typescriptreact'],
                    \ path: 'typescript-language-server',
                    \ args: ['--stdio']
                    \ })
    endif

    if executable('intelephense')
        call add(l:lsp_servers, #{
                    \ name: 'intelephense',
                    \ filetype: ['php'],
                    \ path: 'intelephense',
                    \ args: ['--stdio']
                    \ })
    endif

    if executable('bash-language-server')
        call add(l:lsp_servers, #{
                    \ name: 'bashls',
                    \ filetype: ['sh', 'bash'],
                    \ path: 'bash-language-server',
                    \ args: ['start']
                    \ })
    endif


    if executable('vscode-html-language-server')
        call add(l:lsp_servers, #{
                    \ name: 'html-ls',
                    \ filetype: ['html'],
                    \ path: 'vscode-html-language-server',
                    \ args: ['--stdio']
                    \ })
    endif

    if executable('vscode-css-language-server')
        call add(l:lsp_servers, #{
                    \ name: 'css-ls',
                    \ filetype: ['css', 'scss', 'less'],
                    \ path: 'vscode-css-language-server',
                    \ args: ['--stdio']
                    \ })
    endif

    if executable('vscode-json-language-server')
        call add(l:lsp_servers, #{
                    \ name: 'json-ls',
                    \ filetype: ['json', 'jsonc'],
                    \ path: 'vscode-json-language-server',
                    \ args: ['--stdio']
                    \ })
    endif

    if !empty(l:lsp_servers) && exists('*LspAddServer')
        call LspAddServer(l:lsp_servers)
    endif

    if exists('*LspOptionsSet')
        call LspOptionsSet(#{
                    \ autoComplete: v:true,
                    \ omniComplete: v:true,
                    \ showDiagWithSign: v:true,
                    \ showDiagWithVirtualText: v:false,
                    \ useQuickfixForLocations: v:true,
                    \ highlightDiagInline: v:true
                    \ })
    endif



    " Ukloni pozadinu virtualnom tekstu
    highlight clear LspDiagVirtualTextError
    highlight link LspDiagVirtualTextError Comment

    " Ukloni pozadinu na inline dijagnostici i postavi samo boju teksta
    highlight clear LspDiagInlineError
    highlight LspDiagInlineError ctermfg=Red guifg=#ff5555 cterm=underline gui=underline

    highlight clear LspDiagInlineWarning
    highlight LspDiagInlineWarning ctermfg=Yellow guifg=#f1fa8c cterm=underline gui=underline

    " Brži odziv za CursorHold (u milisekundama)
    set updatetime=300

    function! s:ToggleLspOutline() abort
        for l:nr in range(1, winnr('$'))
            let l:buf = winbufnr(l:nr)
            if getbufvar(l:buf, '&filetype') =~? 'outline' || bufname(l:buf) =~? 'outline'
                execute l:nr . 'wincmd c'
                return
            endif
        endfor
        LspOutline
    endfunction



    augroup lsp_keymaps

        autocmd!
        autocmd User LspAttached nnoremap <buffer> <silent> gd :LspGotoDefinition<CR>
        autocmd User LspAttached nnoremap <buffer> <silent> gr :LspShowReferences<CR>
        autocmd User LspAttached nnoremap <buffer> <silent> K :LspHover<CR>
        autocmd User LspAttached nnoremap <buffer> <silent> <Leader>rn :LspRename<CR>
        autocmd User LspAttached nnoremap <buffer> <silent> <Leader>ca :LspCodeAction<CR>
        autocmd User LspAttached nnoremap <buffer> <silent> [d :LspDiagPrev<CR>
        autocmd User LspAttached nnoremap <buffer> <silent> ]d :LspDiagNext<CR>
        autocmd User LspAttached autocmd CursorHold <buffer> silent! LspDiagCurrent
        autocmd User LspAttached nnoremap <buffer> <silent> <Leader>o :call <SID>ToggleLspOutline()<CR>
    augroup END
endfunction
