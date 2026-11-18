# 0.10.12: `in` používá stejnou rovnost jako ==, Int proti Float se porovná
# přesně (bez zaokrouhlení Int nad 2^53), range s krokem u konce Int64 skončí.
function contains_any(container, value):
    return value in container
end

items = [(1, 2), [3], "a", 1, 2.0]
print "in list:", (1, 2) in items, [3] in items, 1.0 in items, 2 in items, "a" in items, (2, 1) in items
print "not in:", (1, 2) not in items, 5 not in items
print "in tuple:", 2 in (1.0, 2.0), (1,) in ((1,), 2)
print "count/index:", items.count((1, 2)), items.index([3])
print "dynamic in:", contains_any(items, (1, 2)), contains_any(items, 2), contains_any([1.0], 1)

big = 9007199254740993
print "exact ==:", big == 9007199254740992.0, big != 9007199254740992.0, 9007199254740992 == 9007199254740992.0
print "exact order:", big > 9007199254740992.0, 9007199254740992.0 < big, big <= 9007199254740992.0
maximum = 9223372036854775807
print "int max vs 2^63:", maximum < 9223372036854775808.0, maximum == 9223372036854775808.0, 9223372036854775808.0 > maximum
nan = 0.0 / 0.0
print "nan:", 1 == nan, 1 != nan, 1 < nan, nan > 1
print "small:", 1 == 1.0, 2 < 2.5, -3 > -3.5, True == 1.0
function deq(a, b):
    return a == b
end
function dlt(a, b):
    return a < b
end
print "dynamic exact:", deq(big, 9007199254740992.0), deq(9007199254740992.0, 9007199254740992), dlt(9007199254740992.0, big), dlt(big, 9007199254740992.0)

values = []
for i in range(maximum - 5, maximum, 3):
    values.append(i - maximum)
end
print "range up:", values
values = []
minimum = 0 - maximum - 1
for i in range(minimum + 5, minimum, -2):
    values.append(i - minimum)
end
print "range down:", values
steps = 0
for i in range(maximum - 1, maximum, maximum):
    steps += 1
end
print "huge step:", steps
