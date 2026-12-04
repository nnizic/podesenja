vim9script

# Automatsko zatvaranje zagrada i navodnika
inoremap <expr> ( <SID>AutoPairOpen('(')
inoremap <expr> [ <SID>AutoPairOpen('[')
inoremap <expr> { <SID>AutoPairOpen('{')
inoremap <expr> " <SID>AutoPairQuote('"')
inoremap <expr> ' <SID>AutoPairQuote("'")
inoremap <expr> ` <SID>AutoPairQuote('`')

# Preskakanje zatvarajućeg znaka ako je već ispred kursora
inoremap <expr> ) <SID>SkipClosing(')')
inoremap <expr> ] <SID>SkipClosing(']')
inoremap <expr> } <SID>SkipClosing('}')

# Brisanje praznog para na Backspace
inoremap <expr> <BS> <SID>SmartBackspace()

const pairs: dict<string> = {
    '(': ')',
    '[': ']',
    '{': '}',
    '"': '"',
    "'": "'",
    '`': '`',
}

def AutoPairOpen(open_ch: string): string
    const close_ch = pairs[open_ch]
    const after = strpart(getline('.'), col('.') - 1, 1)
    # Ako je zagrada i sljedeći znak je razmak, kraj retka ili zatvarajuća zagrada
    if after == '' || after =~ '\s' || index([')', ']', '}'], after) >= 0
        return open_ch .. close_ch .. "\<Left>"
    endif
    return open_ch
enddef

def AutoPairQuote(quote_ch: string): string
    const line = getline('.')
    const col_idx = col('.') - 1
    const before = col_idx > 0 ? line[col_idx - 1] : ''
    const after = col_idx < len(line) ? line[col_idx] : ''

    # Ako je isti navodnik odmah ispred kursora, preskoči zatvaranje
    if after == quote_ch
        return "\<Right>"
    endif

    # Ne zatvaraj automatski ako smo usred riječi ili iza znaka za bijeg
    if before =~ '\w' || before == '\'
        return quote_ch
    endif

    if after == '' || after =~ '\s' || index([')', ']', '}', ',', ';'], after) >= 0
        return quote_ch .. quote_ch .. "\<Left>"
    endif

    return quote_ch
enddef

def SkipClosing(close_ch: string): string
    const after = strpart(getline('.'), col('.') - 1, 1)
    if after == close_ch
        return "\<Right>"
    endif
    return close_ch
enddef

def SmartBackspace(): string
    const line = getline('.')
    const col_idx = col('.') - 1
    if col_idx > 0 && col_idx < len(line)
        const prev_ch = line[col_idx - 1]
        const next_ch = line[col_idx]
        if get(pairs, prev_ch, '') == next_ch
            return "\<Right>\<BS>\<BS>"
        endif
    endif
    return "\<BS>"
enddef
