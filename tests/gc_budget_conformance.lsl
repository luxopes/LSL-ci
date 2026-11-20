# Rozpočet automatického GC po špičce živých dat (0.11.1): halda se po
# uvolnění nezmenší, ale alokace, které znovu používají uvolněné bloky,
# nesmějí zůstat výrazně pomalejší. Dřív každý sběr po 2 MiB procházel celou
# haldu (~10× pomalejší). Porovnává se poměr časů, ne absolutní čas.
function build(count):
    items = []
    index = 0
    while index < count:
        items.append([String(index), index * 0.5, index])
        index += 1
    end
    return len(items)
end

function churn(count):
    start = monotonic()
    index = 0
    while index < count:
        value = [index, String(index)]
        index += 1
    end
    return monotonic() - start
end

before = churn(600000)
print "spike:", build(300000)
call gc()
after = churn(600000)
again = churn(600000)
print "after spike within 4x:", after < before * 4 + 0.05, again < before * 4 + 0.05
