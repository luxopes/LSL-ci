# Měření pauzy GC (stop-the-world): doba gc() při N živých objektech.
# Shell s dlouho žijícími daty: pauza roste s počtem živých objektů (mark)
# i s velikostí haldy (sweep). Spuštění: lslc tools/bench/gc_pause.lsl X && ./X
function build(count):
    items = []
    index = 0
    while index < count:
        # Typický mix shellu: malé seznamy, Stringy a Floaty v boxech.
        items.append([String(index), index * 0.5, index])
        index += 1
    end
    return items
end

function measure(count):
    live = build(count)
    call gc()
    best = 1000.0
    total = 0.0
    for round in range(5):
        start = monotonic()
        call gc()
        elapsed = monotonic() - start
        total += elapsed
        if elapsed < best:
            best = elapsed
        end
    end
    objects = count * 5
    print count * 5, "live objects:", "min", Int(best * 100000) / 100.0, "ms", "avg", Int(total / 5 * 100000) / 100.0, "ms", len(live)
end

function churn():
    # Alokace bez živých dat: automatický GC podle rozpočtu.
    start = monotonic()
    index = 0
    while index < 2000000:
        value = [index, String(index)]
        index += 1
    end
    print "2M short-lived allocations:", Int((monotonic() - start) * 1000), "ms"
end

for count in [1000, 10000, 100000, 400000]:
    call measure(count)
end
call churn()
