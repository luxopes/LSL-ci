# float_matmul: součin rozměrů nesmí přetéct (0.10.12). m = 2^62 + 1 dává
# m * 4 = 4 po přetečení: kontrola délek prošla a smyčka psala za výsledek.
function filled(count, value):
    data = FloatArray()
    for index in range(count):
        data.append(value)
    end
    return data
end

m = 4611686018427387905
safe:
    product = float_matmul(filled(4, 1.0), filled(16, 2.0), m, 4, 4)
    print "wrapped shape accepted", len(product)
end
print last_error()
safe:
    product = float_matmul(FloatArray(), FloatArray(), 3037000500, 0, 3037000500)
    print "huge result accepted", len(product)
end
print last_error()
safe:
    product = float_matmul(filled(4, 1.0), filled(4, 1.0), 3, 2, 2)
    print "shape mismatch accepted", len(product)
end
print last_error()
print float_matmul(filled(4, 1.0), filled(4, 2.0), 2, 2, 2)
