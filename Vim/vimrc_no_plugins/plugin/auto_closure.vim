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

def IsStringPrefix(line: string, col_idx: number): bool
    if col_idx <= 0
        return false
    endif
    const prefix = strpart(line, 0, col_idx)
    return prefix =~? '\v(^|[^[:alnum:]_])(f|r|b|u|t|fr|rf|br|rb|ur|ru|ft|tf)$'
enddef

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
    const two_before = col_idx >= 2 ? strpart(line, col_idx - 2, 2) : ''
    const after = col_idx < len(line) ? line[col_idx] : ''
    const three_after = col_idx + 3 <= len(line) ? strpart(line, col_idx, 3) : ''

    # Ako su već upisana dva ista navodnika (npr. ""), treći otvara trostruki par
    if two_before == quote_ch .. quote_ch && after == ''
        return quote_ch .. quote_ch .. quote_ch .. quote_ch .. "\<Left>\<Left>\<Left>"
    endif

    # Preskoči trostruki zatvarajući navodnik ako je već ispred kursora
    if three_after == quote_ch .. quote_ch .. quote_ch
        return "\<Right>\<Right>\<Right>"
    endif

    # Ako je isti navodnik odmah ispred kursora, preskoči zatvaranje
    if after == quote_ch
        return "\<Right>"
    endif

    # Ne zatvaraj automatski iza znaka za bijeg
    if before == '\'
        return quote_ch
    endif

    # Ne zatvaraj usred riječi, osim ako je ispred valjan prefiks string-a (npr. f", r", b", u", t", fr")
    if before =~ '\w' && !IsStringPrefix(line, col_idx)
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

    # Brisanje praznog trostrukog para (npr. """|""" ili '''|''')
    if col_idx >= 3 && col_idx + 3 <= len(line)
        const prev_three = strpart(line, col_idx - 3, 3)
        const next_three = strpart(line, col_idx, 3)
        if prev_three == next_three && index(['"""', "'''", '```'], prev_three) >= 0
            return "\<Right>\<Right>\<Right>" .. repeat("\<BS>", 6)
        endif
    endif

    # Brisanje praznog jednostrukog para
    if col_idx > 0 && col_idx < len(line)
        const prev_ch = line[col_idx - 1]
        const next_ch = line[col_idx]
        if get(pairs, prev_ch, '') == next_ch
            return "\<Right>\<BS>\<BS>"
        endif
    endif

    return "\<BS>"
enddef
