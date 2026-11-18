# Optimalizace 0.10.11 nesmí změnit chování: lokální Float bez objektu,
# sdílené desetinné literály, sdílené boxy Int/Bool/None, Bool and/or
# bez boxů, Float op Any a Float(Int) ve stromu. Očekávaný výstup vytvořil
# překladač 0.10.10 (bez těchto optimalizací).

function noisy(flag, text):
    print "eval", text
    return flag
end

function literals():
    a = 0.5
    b = 0.5
    a += 1.0
    print "literal", a, b, 0.5
    c = 2.0
    c = c * c
    print "square", c, 2.0
end

function locals_and_calls(n):
    total = 0.0
    scale = 1.5
    for i in range(n):
        total = total + Float(i) * scale
        total -= 0.25
    end
    values = [total, scale]
    print "loop", total, values, type(total)
    scale = Float(n) / 4
    print "int division", scale
    copy = total
    total += 1.0
    print "copy", copy, total
    return total
end

function from_any(items):
    acc = 0.0
    for item in items:
        acc = acc + item
        acc = acc * 1.0
    end
    return acc
end

function mixed(any_value):
    x = 3.0
    print "add", x + any_value, any_value + x
    print "sub", x - any_value, any_value - x
    print "mul", x * any_value, any_value * x
    print "div", x / any_value, any_value / x
end

function errors():
    x = 2.0
    for bad in ["text", None, [1]]:
        safe:
            print x + bad
        end
        print "error +", last_error()
        safe:
            print x - bad
        end
        print "error -", last_error()
        safe:
            print bad * x
        end
        print "error *", last_error()
        safe:
            print x / bad
        end
        print "error /", last_error()
    end
    zero = 0
    safe:
        y = Float(zero) + 1 / zero
        print y
    end
    print "zero", last_error()
    print "float zero", x / 0.0, -x / 0.0
end

function reassign_any(flag):
    v = 1.5
    if flag:
        v = Float("2.25")
    end
    v += 1
    v *= 2
    return v
end

function bools(a, b):
    p = a > 0 and b > 0
    q = a > 0 or noisy(False, "right of or")
    r = a < 0 and noisy(True, "right of and")
    print "bool", p, q, r, type(p), type(q)
    print "mixed and/or", a and b, 0 or b, a or None
end

function boxes():
    items = []
    for value in [-258, -257, -256, -1, 0, 1, 255, 1023, 1024, 5000]:
        items.append(value)
    end
    items.append(True)
    items.append(False)
    items.append(None)
    garbage = []
    for round in range(20000):
        garbage.append([round, round * 2.5])
    end
    garbage = []
    call gc()
    print "boxes", items
    total = 0
    for value in items[0:10]:
        total += value
    end
    print "sum", total, items[10] == True, items[12] == None
end

function compare_floats(limit):
    x = 0.0
    steps = 0
    while x < limit:
        x = x + 0.75
        steps += 1
    end
    print "compare", steps, x, x >= limit, max(x, 1.0), min(x, 1.0)
end

call literals()
print "returned", locals_and_calls(10)
print "any", from_any([1, 2.5, True, 4])
call mixed(2)
call mixed(0.5)
call mixed(True)
call errors()
print "reassign", reassign_any(True), reassign_any(False)
call bools(2, 3)
call bools(-1, 3)
call boxes()
call compare_floats(10)
