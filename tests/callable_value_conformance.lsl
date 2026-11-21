# 0.11.2: volání hodnoty, která není funkce, je TypeError (dřív pád procesu).
function inc(x):
    return x + 1
end
function apply(f, x):
    return f(x)
end
items = [10, 20, 30]
number = 5
nothing = None
print apply(inc, 1)
g = inc
print g(41)
try:
    print items(1)
else:
    print last_error().split(" at ")[0]
end
try:
    print number(1)
else:
    print last_error().split(" at ")[0]
end
try:
    call nothing(1)
else:
    print last_error().split(" at ")[0]
end
try:
    print apply(items, 1)
else:
    print last_error().split(" at ")[0]
end
print "callable value conformance passed"
