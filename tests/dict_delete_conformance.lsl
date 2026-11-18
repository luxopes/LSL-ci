# Mazání ze slovníku s indexem (0.10.12 bez přehashování): po každém mazání
# musí sedět vyhledání, pořadí vložení i opětovné vložení. Pseudonáhodné
# pořadí (LCG) a kolizní klíče (String i Int).
state = [12345]
function next_random(limit):
    state[0] = (state[0] * 1103515245 + 12345) % 2147483648
    return state[0] % limit
end

function verify_table(table, reference, label):
    if len(table) != len(reference):
        print label, "length differs", len(table), len(reference)
        return False
    end
    keys = List(table.keys())
    for position in range(len(keys)):
        if keys[position] != reference[position][0] or table[keys[position]] != reference[position][1]:
            print label, "order differs at", position
            return False
        end
    end
    for item in reference:
        if not (item[0] in table) or table[item[0]] != item[1]:
            print label, "lookup failed", item[0]
            return False
        end
    end
    return True
end

table = {}
reference = []
for index in range(3000):
    key = index * 7
    if index % 2 == 0:
        key = "k" + String(index)
    end
    table[key] = index
    reference.append([key, index])
end
ok = True
for round in range(2500):
    victim = next_random(len(reference))
    key = reference[victim][0]
    del(table[key])
    call reference.pop(victim)
    if key in table:
        print "deleted key still present", key
        ok = False
    end
    if round % 7 == 0:
        fresh = "r" + String(round)
        table[fresh] = round
        reference.append([fresh, round])
    end
    if round % 250 == 0 and not verify_table(table, reference, "round " + String(round)):
        ok = False
    end
end
print "random delete:", ok and verify_table(table, reference, "final"), len(table)

# Mazání od konce a od začátku.
ordered = {}
for index in range(500):
    ordered[index] = index * 2
end
for index in range(499, 249, -1):
    del(ordered[index])
end
for index in range(0, 100):
    del(ordered[index])
end
print "ends:", len(ordered), List(ordered.keys())[0], List(ordered.keys())[149], ordered[200]
