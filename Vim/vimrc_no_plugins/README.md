# Vim 9.2 + LSP (`yegappan/lsp`) konfiguracija

Minimalistička i prenosiva Vim 9.2 postava za rad na više računala (Arch Linux na PC-u s `xfce4` i laptopu s `i3wm`), bez teških eksternih *plugin* upravitelja.

## Struktura datoteka

```
~/.vimrc
~/.vim/
├── pack/
│   └── ... (uključujući yegappan/lsp)
├── color/
│   └── gizeberg.vim
└── plugin/
    ├── lsp_setup.vim
    └── auto_closure.vim

```

* **`~/.vimrc`**: osnovne postavke Vim-a, `<Leader>` tipka, sučelje, izgled dijagnostike i osnovna mapiranja.

* **`~/.vim/plugin/lsp_setup.vim`**: uvjetna registracija jezičnih servera (`executable()`) preko `LspAddServer`, dijagnostika i LSP prečice.

* **`~/.vim/plugin/auto_closure.vim`**: lagana `vim9script` skripta za automatsko zatvaranje zagrada i navodnika, podršku za Python prefikse i trostruke navodnike, preskakanje zatvarajućeg znaka te brisanje praznog para na `<BS>`.

## Podržani jezični serveri (`lsp_setup.vim`)

Registrirani kroz `s:SetupLsp()` i `LspAddServer` uz provjeru `executable()`:

* **Python**: `pyright-langserver --stdio` (ili `pyright --stdio`)

* **C / C++**: `clangd`

* **TypeScript / JavaScript**: `typescript-language-server --stdio` (`tsls`, za `javascript`, `javascriptreact`, `typescript`, `typescriptreact`)

* **PHP**: `intelephense --stdio`

* **Bash / Shell**: `bash-language-server start` (`bashls`, za `sh`, `bash`)

* **HTML**: `vscode-html-language-server --stdio` (`html-ls`, iz paketa `vscode-langservers-extracted`)

* **CSS / SCSS / LESS**: `vscode-css-language-server --stdio` (`css-ls`, iz paketa `vscode-langservers-extracted`)

* **JSON / JSONC**: `vscode-json-language-server --stdio` (`json-ls`, iz paketa `vscode-langservers-extracted`)

## Kratice i ponašanje

### LSP i dijagnostika (`lsp_setup.vim` i `.vimrc`)

| Kratice / okidač | Način / kontekst | Funkcija | 
| ----- | ----- | ----- | 
| `<Leader>o` | Normal | Prebacuje (`toggle`) prikaz `LspOutline` stabla simbola | 
| `<Leader>l` | Normal | Otvara popis dijagnostike / grešaka u novom prozoru | 
| `gd` | Normal | Skok na definiciju simbola (`:LspGotoDefinition`) | 
| `:LspHover` | Command | Prikazuje *hover* informacije o simbolu pod kursorom | 
| `:LspShowAllServers` / `:LspShowServers` | Command | Pregled registriranih i aktivnih LSP servera | 
| `:LspDiagCurrent` | Command / `CursorHold` | Prikaz trenutne dijagnostike | 

### Automatsko zatvaranje (`auto_closure.vim`)

| Znak / tipka | Način | Ponašanje | 
| ----- | ----- | ----- | 
| `(`, `[`, `{` | Insert | Ubacuje odgovarajući par i postavlja kursor između znakova (kad je sljedeći znak prazan, razmak ili zatvarajuća zagrada) | 
| `"`, `'`, `` ` `` | Insert | Zatvara par kad nije usred riječi ili iza znaka za bijeg (`\`), podržava Python prefikse *string*-ova (`f`, `r`, `b`, `u`, `t`, `fr`, `rf`, `br`, `rb`, `ur`, `ru`, `ft`, `tf`) te izbjegava udvostručavanje apostrofa unutar riječi | 
| `"""`, `'''`, ```` ``` ```` | Insert | Treći uzastopni navodnik na kraju retka širi par na šest znakova (`"""|"""`) s kursorom u sredini, a postojeći zatvarajući trostruki navodnik se preskače | 
| `)`, `]`, `}` | Insert | Preskače znak ako se već nalazi neposredno ispred kursora | 
| `<BS>` | Insert | Briše cijeli prazan jednostruki par (npr. `()`, `[]`, `{}`, `""`, `''`, ` ` \`\`) ili prazan trostruki par (npr. `""""""`, \`''''''\`) | 

### Sučelje i ostale kratice (`.vimrc`)

| Kratice / postavka | Način | Funkcija | 
| ----- | ----- | ----- | 
| `<C-n>` | Normal | Prebacuje prikaz `netrw` pregledača datoteka | 
| Dijagnostika bez pozadine | Highlight | Naglašavanje grešaka obojenim tekstom / *inline* bez obojenih pozadinskih blokova preko retka | 

## Brza provjera ispravnosti

1. Provjeri učitane skripte i poruke: `:scriptnames` i `:messages`.

2. Provjeri dostupnost vanjskih servera u terminalu:

   ```
   command -v pyright-langserver clangd typescript-language-server intelephense bash-language-server vscode-html-language-server vscode-css-language-server vscode-json-language-server
   
   ```

3. U `.py`, `.html`, `.css` ili `.json` datoteci provjeri `:set omnifunc?` (`lsp#omni`) i `:LspShowServers`.

4. U *insert* modu testiraj `func(`, `f"tekst"`, `"""` te brisanje praznih parova s `<BS>`.