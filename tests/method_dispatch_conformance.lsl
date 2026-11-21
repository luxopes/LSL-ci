# 0.11.2: metoda předka volající self.m() dosáhne přepsané metody potomka
# (dřív se volala metoda předka), x.m() bez známé třídy u metody více tříd.
class Shape:
    function init(self, name):
        self.name = name
        self.label = self.describe()
    end
    function describe(self):
        return "shape " + self.name
    end
    function area(self):
        return 0
    end
    function report(self):
        return self.describe() + " area " + String(self.area())
    end
    function scaled(self, factor, extra=0):
        return self.area() * factor + extra
    end
end
class Square(Shape):
    function init(self, side):
        origin.init("square")
        self.side = side
    end
    function area(self):
        return self.side * self.side
    end
end
class Cube(Square):
    function describe(self):
        return "cube " + origin.describe()
    end
    function area(self):
        return 6 * self.side * self.side
    end
end
class Other:
    function describe(self):
        return "other"
    end
end
function show(value):
    return value.describe()
end
s = Shape("plain")
q = Square(3)
c = Cube(2)
print s.report()
print q.report()
print c.report()
print s.label, "|", q.label, "|", c.label
print q.scaled(2), c.scaled(2, extra=1), c.scaled(factor=1)
print show(s), "|", show(q), "|", show(c), "|", show(Other())
for item in [s, q, c, Other()]:
    print item.describe()
end
try:
    print show({"name": "dict"})
else:
    print last_error()
end
try:
    print show(5)
else:
    print last_error()
end
print "method dispatch conformance passed"
