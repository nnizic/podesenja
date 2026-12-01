# Vim 9.2 LSP & Native Workflow Setup

Lagana konfiguracija za **Vim 9.2** (`+vim9script`) temeljena na `yegappan/lsp` i ugrađenim značajkama Vim-a, bez teških _plugin_ menadžera i suvišnih dodataka.

## Struktura datoteka

- `~/.vimrc` — osnovne Vim postavke, `completeopt`, `Tab` / `Shift-Tab` / `CR` za _popup_ izbornik i `netrw` stablo datoteka na `<C-n>`.
- `~/.vim/plugin/lsp_setup.vim` — registracija language servera, `LspOptionsSet`, inline dijagnostika bez pozadine, `CursorHold` ispis greške preko `:LspDiagCurrent` i _toggle_ za `:LspOutline` na `<Leader>o`.
- `~/.vim/pack/*/start/lsp` — `yegappan/lsp` plugin.

## Što treba instalirati

### 1. Vim 9.2 i `yegappan/lsp`

Provjeri verziju Vim-a:

```bash
vim --version | head -n 5

Instalacija yegappan/lsp u ~/.vim/pack:
Bash

mkdir -p ~/.vim/pack/plugins/start
git clone [https://github.com/yegappan/lsp.git](https://github.com/yegappan/lsp.git) ~/.vim/pack/plugins/start/lsp

Zatim unutar Vim-a generiraj helptags:
Vim Script

:helptags ALL

2. Language serveri (po jezicima)

Instaliraj samo one servere za jezike koje koristiš (lsp_setup.vim provjerava dostupnost preko executable()):

    Python (pyright):
    Bash

    npm install -g pyright

    (ili pip install pyright / pipx install pyright, ovisno o okruženju)

    C / C++ (clangd):
    Bash

    sudo apt install clangd

    JavaScript / TypeScript (typescript-language-server):
    Bash

    npm install -g typescript typescript-language-server

    PHP (intelephense):
    Bash

    npm install -g intelephense

    Shell / Bash (bash-language-server):
    Bash

    npm install -g bash-language-server

Brza provjera u terminalu što je dostupno u PATH:
Bash

command -v pyright-langserver pyright clangd typescript-language-server intelephense bash-language-server

Ključne prečice i ponašanje
Navigacija i datoteke

    <C-n> — toggle bočnog netrw stabla datoteka (:Lexplore).

    <Leader>o — toggle pregleda simbola u datoteci (:LspOutline).

LSP radnje i dijagnostika

    gd — skok na definiciju (:LspGotoDefinition).

    gr — prikaz referenci (:LspShowReferences).

    K — dokumentacija / tipovi (:LspHover).

    <Leader>rn — preimenovanje simbola (:LspRename).

    <Leader>ca — code actions (:LspCodeAction).

    [d / ]d — skok na prethodnu / sljedeću dijagnostiku (:LspDiagPrev / :LspDiagNext).

    CursorHold (updatetime=300) — automatski poziva :LspDiagCurrent kad zastaneš kursorom u retku s greškom.

    <Tab> / <S-Tab> — kretanje kroz popup izbornik dok je otvoren (pumvisible()).

    <CR> — potvrda odabira iz popup izbornika bez skoka u novi red kad je izbornik otvoren.

Provjera rada u Vim-u

    Otvori datoteku podržanog tipa (npr. .py, .c, .js, .php, .sh).

    Pokreni :LspShowAllServers i provjeri status servera (running za aktivni jezik).

    Postavi kursor na simbol i pritisni K ili testiraj grešku i pričekaj 300 ms za ispis preko :LspDiagCurrent.
```
