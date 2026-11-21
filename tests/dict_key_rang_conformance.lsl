# 0.11.2: měnitelná kolekce jako klíč slovníku i za běhu (ze seznamu,
# z parametru) je TypeError; rang(...) jako List u kraje Int64 skončí.
function put(d, k):
    d[k] = 1
end
d = {}
for k in [[1], {"a": 1}, set([1]), (1, 2), "x", 3]:
    try:
        call put(d, k)
        print "stored", type(k)
    else:
        print last_error().split(" at ")[0]
    end
end
keys = [[2]]
try:
    d[keys[0]] = 2
else:
    print last_error().split(" at ")[0]
end
print len(d)
print len(rang(9223372036854775800, 9223372036854775807, 5)), rang(9223372036854775800, 9223372036854775807, 3)
print rang(-9223372036854775800, -9223372036854775807 - 1, -3)
print rang(10, 0, -3), rang(0), len(rang(5))
try:
    print len(rang(0, 9223372036854775807))
else:
    print last_error().split(" at ")[0]
end
print "dict key and rang conformance passed"
