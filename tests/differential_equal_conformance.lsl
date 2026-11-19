# Dynamická rovnost a porovnání Any (Float, Int, Bool, None, String, List) s literály
# a navzájem, i ve větvi type(x) == ... . 0.10.12-0.10.14: Float == 0 ve veřejném
# programu vyhodilo TypeError (typovaná deklarace v __lsl_equal). Očekávaný výstup
# z překladače 0.10.10; kontroluje tools/release/differential_check.py.
function guard(a, b, n):
    if type(b) == "Int":
        print n, "guard", a == 0, a != 0, a == b, 0 == a, a == False
    end
    if type(a) == "Float":
        print n, "guardf", a == 0, a == 1, a == b, b == 0
    end
end
function drive(fa, ia, za, ba, fb, na, sa, la):
    try:
        print 1, fa == fa, fa != fa
    else:
        print 1, "error", String(last_error()).split(":")[0]
    end
    try:
        print 2, fa == ia, fa != ia
    else:
        print 2, "error", String(last_error()).split(":")[0]
    end
    try:
        print 3, fa == za, fa != za
    else:
        print 3, "error", String(last_error()).split(":")[0]
    end
    try:
        print 4, fa == ba, fa != ba
    else:
        print 4, "error", String(last_error()).split(":")[0]
    end
    try:
        print 5, fa == fb, fa != fb
    else:
        print 5, "error", String(last_error()).split(":")[0]
    end
    try:
        print 6, fa == na, fa != na
    else:
        print 6, "error", String(last_error()).split(":")[0]
    end
    try:
        print 7, fa == sa, fa != sa
    else:
        print 7, "error", String(last_error()).split(":")[0]
    end
    try:
        print 8, fa == la, fa != la
    else:
        print 8, "error", String(last_error()).split(":")[0]
    end
    try:
        print 9, fa == 0, fa != 0
    else:
        print 9, "error", String(last_error()).split(":")[0]
    end
    try:
        print 10, fa == 0.0, fa != 0.0
    else:
        print 10, "error", String(last_error()).split(":")[0]
    end
    try:
        print 11, fa == -0.0, fa != -0.0
    else:
        print 11, "error", String(last_error()).split(":")[0]
    end
    try:
        print 12, fa == 1, fa != 1
    else:
        print 12, "error", String(last_error()).split(":")[0]
    end
    try:
        print 13, fa == 1.0, fa != 1.0
    else:
        print 13, "error", String(last_error()).split(":")[0]
    end
    try:
        print 14, fa == True, fa != True
    else:
        print 14, "error", String(last_error()).split(":")[0]
    end
    try:
        print 15, fa == False, fa != False
    else:
        print 15, "error", String(last_error()).split(":")[0]
    end
    try:
        print 16, fa == 2.5, fa != 2.5
    else:
        print 16, "error", String(last_error()).split(":")[0]
    end
    try:
        print 17, fa == -3, fa != -3
    else:
        print 17, "error", String(last_error()).split(":")[0]
    end
    try:
        print 18, fa == None, fa != None
    else:
        print 18, "error", String(last_error()).split(":")[0]
    end
    try:
        print 19, fa == "0", fa != "0"
    else:
        print 19, "error", String(last_error()).split(":")[0]
    end
    try:
        print 20, ia == fa, ia != fa
    else:
        print 20, "error", String(last_error()).split(":")[0]
    end
    try:
        print 21, ia == ia, ia != ia
    else:
        print 21, "error", String(last_error()).split(":")[0]
    end
    try:
        print 22, ia == za, ia != za
    else:
        print 22, "error", String(last_error()).split(":")[0]
    end
    try:
        print 23, ia == ba, ia != ba
    else:
        print 23, "error", String(last_error()).split(":")[0]
    end
    try:
        print 24, ia == fb, ia != fb
    else:
        print 24, "error", String(last_error()).split(":")[0]
    end
    try:
        print 25, ia == na, ia != na
    else:
        print 25, "error", String(last_error()).split(":")[0]
    end
    try:
        print 26, ia == sa, ia != sa
    else:
        print 26, "error", String(last_error()).split(":")[0]
    end
    try:
        print 27, ia == la, ia != la
    else:
        print 27, "error", String(last_error()).split(":")[0]
    end
    try:
        print 28, ia == 0, ia != 0
    else:
        print 28, "error", String(last_error()).split(":")[0]
    end
    try:
        print 29, ia == 0.0, ia != 0.0
    else:
        print 29, "error", String(last_error()).split(":")[0]
    end
    try:
        print 30, ia == -0.0, ia != -0.0
    else:
        print 30, "error", String(last_error()).split(":")[0]
    end
    try:
        print 31, ia == 1, ia != 1
    else:
        print 31, "error", String(last_error()).split(":")[0]
    end
    try:
        print 32, ia == 1.0, ia != 1.0
    else:
        print 32, "error", String(last_error()).split(":")[0]
    end
    try:
        print 33, ia == True, ia != True
    else:
        print 33, "error", String(last_error()).split(":")[0]
    end
    try:
        print 34, ia == False, ia != False
    else:
        print 34, "error", String(last_error()).split(":")[0]
    end
    try:
        print 35, ia == 2.5, ia != 2.5
    else:
        print 35, "error", String(last_error()).split(":")[0]
    end
    try:
        print 36, ia == -3, ia != -3
    else:
        print 36, "error", String(last_error()).split(":")[0]
    end
    try:
        print 37, ia == None, ia != None
    else:
        print 37, "error", String(last_error()).split(":")[0]
    end
    try:
        print 38, ia == "0", ia != "0"
    else:
        print 38, "error", String(last_error()).split(":")[0]
    end
    try:
        print 39, za == fa, za != fa
    else:
        print 39, "error", String(last_error()).split(":")[0]
    end
    try:
        print 40, za == ia, za != ia
    else:
        print 40, "error", String(last_error()).split(":")[0]
    end
    try:
        print 41, za == za, za != za
    else:
        print 41, "error", String(last_error()).split(":")[0]
    end
    try:
        print 42, za == ba, za != ba
    else:
        print 42, "error", String(last_error()).split(":")[0]
    end
    try:
        print 43, za == fb, za != fb
    else:
        print 43, "error", String(last_error()).split(":")[0]
    end
    try:
        print 44, za == na, za != na
    else:
        print 44, "error", String(last_error()).split(":")[0]
    end
    try:
        print 45, za == sa, za != sa
    else:
        print 45, "error", String(last_error()).split(":")[0]
    end
    try:
        print 46, za == la, za != la
    else:
        print 46, "error", String(last_error()).split(":")[0]
    end
    try:
        print 47, za == 0, za != 0
    else:
        print 47, "error", String(last_error()).split(":")[0]
    end
    try:
        print 48, za == 0.0, za != 0.0
    else:
        print 48, "error", String(last_error()).split(":")[0]
    end
    try:
        print 49, za == -0.0, za != -0.0
    else:
        print 49, "error", String(last_error()).split(":")[0]
    end
    try:
        print 50, za == 1, za != 1
    else:
        print 50, "error", String(last_error()).split(":")[0]
    end
    try:
        print 51, za == 1.0, za != 1.0
    else:
        print 51, "error", String(last_error()).split(":")[0]
    end
    try:
        print 52, za == True, za != True
    else:
        print 52, "error", String(last_error()).split(":")[0]
    end
    try:
        print 53, za == False, za != False
    else:
        print 53, "error", String(last_error()).split(":")[0]
    end
    try:
        print 54, za == 2.5, za != 2.5
    else:
        print 54, "error", String(last_error()).split(":")[0]
    end
    try:
        print 55, za == -3, za != -3
    else:
        print 55, "error", String(last_error()).split(":")[0]
    end
    try:
        print 56, za == None, za != None
    else:
        print 56, "error", String(last_error()).split(":")[0]
    end
    try:
        print 57, za == "0", za != "0"
    else:
        print 57, "error", String(last_error()).split(":")[0]
    end
    try:
        print 58, ba == fa, ba != fa
    else:
        print 58, "error", String(last_error()).split(":")[0]
    end
    try:
        print 59, ba == ia, ba != ia
    else:
        print 59, "error", String(last_error()).split(":")[0]
    end
    try:
        print 60, ba == za, ba != za
    else:
        print 60, "error", String(last_error()).split(":")[0]
    end
    try:
        print 61, ba == ba, ba != ba
    else:
        print 61, "error", String(last_error()).split(":")[0]
    end
    try:
        print 62, ba == fb, ba != fb
    else:
        print 62, "error", String(last_error()).split(":")[0]
    end
    try:
        print 63, ba == na, ba != na
    else:
        print 63, "error", String(last_error()).split(":")[0]
    end
    try:
        print 64, ba == sa, ba != sa
    else:
        print 64, "error", String(last_error()).split(":")[0]
    end
    try:
        print 65, ba == la, ba != la
    else:
        print 65, "error", String(last_error()).split(":")[0]
    end
    try:
        print 66, ba == 0, ba != 0
    else:
        print 66, "error", String(last_error()).split(":")[0]
    end
    try:
        print 67, ba == 0.0, ba != 0.0
    else:
        print 67, "error", String(last_error()).split(":")[0]
    end
    try:
        print 68, ba == -0.0, ba != -0.0
    else:
        print 68, "error", String(last_error()).split(":")[0]
    end
    try:
        print 69, ba == 1, ba != 1
    else:
        print 69, "error", String(last_error()).split(":")[0]
    end
    try:
        print 70, ba == 1.0, ba != 1.0
    else:
        print 70, "error", String(last_error()).split(":")[0]
    end
    try:
        print 71, ba == True, ba != True
    else:
        print 71, "error", String(last_error()).split(":")[0]
    end
    try:
        print 72, ba == False, ba != False
    else:
        print 72, "error", String(last_error()).split(":")[0]
    end
    try:
        print 73, ba == 2.5, ba != 2.5
    else:
        print 73, "error", String(last_error()).split(":")[0]
    end
    try:
        print 74, ba == -3, ba != -3
    else:
        print 74, "error", String(last_error()).split(":")[0]
    end
    try:
        print 75, ba == None, ba != None
    else:
        print 75, "error", String(last_error()).split(":")[0]
    end
    try:
        print 76, ba == "0", ba != "0"
    else:
        print 76, "error", String(last_error()).split(":")[0]
    end
    try:
        print 77, fb == fa, fb != fa
    else:
        print 77, "error", String(last_error()).split(":")[0]
    end
    try:
        print 78, fb == ia, fb != ia
    else:
        print 78, "error", String(last_error()).split(":")[0]
    end
    try:
        print 79, fb == za, fb != za
    else:
        print 79, "error", String(last_error()).split(":")[0]
    end
    try:
        print 80, fb == ba, fb != ba
    else:
        print 80, "error", String(last_error()).split(":")[0]
    end
    try:
        print 81, fb == fb, fb != fb
    else:
        print 81, "error", String(last_error()).split(":")[0]
    end
    try:
        print 82, fb == na, fb != na
    else:
        print 82, "error", String(last_error()).split(":")[0]
    end
    try:
        print 83, fb == sa, fb != sa
    else:
        print 83, "error", String(last_error()).split(":")[0]
    end
    try:
        print 84, fb == la, fb != la
    else:
        print 84, "error", String(last_error()).split(":")[0]
    end
    try:
        print 85, fb == 0, fb != 0
    else:
        print 85, "error", String(last_error()).split(":")[0]
    end
    try:
        print 86, fb == 0.0, fb != 0.0
    else:
        print 86, "error", String(last_error()).split(":")[0]
    end
    try:
        print 87, fb == -0.0, fb != -0.0
    else:
        print 87, "error", String(last_error()).split(":")[0]
    end
    try:
        print 88, fb == 1, fb != 1
    else:
        print 88, "error", String(last_error()).split(":")[0]
    end
    try:
        print 89, fb == 1.0, fb != 1.0
    else:
        print 89, "error", String(last_error()).split(":")[0]
    end
    try:
        print 90, fb == True, fb != True
    else:
        print 90, "error", String(last_error()).split(":")[0]
    end
    try:
        print 91, fb == False, fb != False
    else:
        print 91, "error", String(last_error()).split(":")[0]
    end
    try:
        print 92, fb == 2.5, fb != 2.5
    else:
        print 92, "error", String(last_error()).split(":")[0]
    end
    try:
        print 93, fb == -3, fb != -3
    else:
        print 93, "error", String(last_error()).split(":")[0]
    end
    try:
        print 94, fb == None, fb != None
    else:
        print 94, "error", String(last_error()).split(":")[0]
    end
    try:
        print 95, fb == "0", fb != "0"
    else:
        print 95, "error", String(last_error()).split(":")[0]
    end
    try:
        print 96, na == fa, na != fa
    else:
        print 96, "error", String(last_error()).split(":")[0]
    end
    try:
        print 97, na == ia, na != ia
    else:
        print 97, "error", String(last_error()).split(":")[0]
    end
    try:
        print 98, na == za, na != za
    else:
        print 98, "error", String(last_error()).split(":")[0]
    end
    try:
        print 99, na == ba, na != ba
    else:
        print 99, "error", String(last_error()).split(":")[0]
    end
    try:
        print 100, na == fb, na != fb
    else:
        print 100, "error", String(last_error()).split(":")[0]
    end
    try:
        print 101, na == na, na != na
    else:
        print 101, "error", String(last_error()).split(":")[0]
    end
    try:
        print 102, na == sa, na != sa
    else:
        print 102, "error", String(last_error()).split(":")[0]
    end
    try:
        print 103, na == la, na != la
    else:
        print 103, "error", String(last_error()).split(":")[0]
    end
    try:
        print 104, na == 0, na != 0
    else:
        print 104, "error", String(last_error()).split(":")[0]
    end
    try:
        print 105, na == 0.0, na != 0.0
    else:
        print 105, "error", String(last_error()).split(":")[0]
    end
    try:
        print 106, na == -0.0, na != -0.0
    else:
        print 106, "error", String(last_error()).split(":")[0]
    end
    try:
        print 107, na == 1, na != 1
    else:
        print 107, "error", String(last_error()).split(":")[0]
    end
    try:
        print 108, na == 1.0, na != 1.0
    else:
        print 108, "error", String(last_error()).split(":")[0]
    end
    try:
        print 109, na == True, na != True
    else:
        print 109, "error", String(last_error()).split(":")[0]
    end
    try:
        print 110, na == False, na != False
    else:
        print 110, "error", String(last_error()).split(":")[0]
    end
    try:
        print 111, na == 2.5, na != 2.5
    else:
        print 111, "error", String(last_error()).split(":")[0]
    end
    try:
        print 112, na == -3, na != -3
    else:
        print 112, "error", String(last_error()).split(":")[0]
    end
    try:
        print 113, na == None, na != None
    else:
        print 113, "error", String(last_error()).split(":")[0]
    end
    try:
        print 114, na == "0", na != "0"
    else:
        print 114, "error", String(last_error()).split(":")[0]
    end
    try:
        print 115, sa == fa, sa != fa
    else:
        print 115, "error", String(last_error()).split(":")[0]
    end
    try:
        print 116, sa == ia, sa != ia
    else:
        print 116, "error", String(last_error()).split(":")[0]
    end
    try:
        print 117, sa == za, sa != za
    else:
        print 117, "error", String(last_error()).split(":")[0]
    end
    try:
        print 118, sa == ba, sa != ba
    else:
        print 118, "error", String(last_error()).split(":")[0]
    end
    try:
        print 119, sa == fb, sa != fb
    else:
        print 119, "error", String(last_error()).split(":")[0]
    end
    try:
        print 120, sa == na, sa != na
    else:
        print 120, "error", String(last_error()).split(":")[0]
    end
    try:
        print 121, sa == sa, sa != sa
    else:
        print 121, "error", String(last_error()).split(":")[0]
    end
    try:
        print 122, sa == la, sa != la
    else:
        print 122, "error", String(last_error()).split(":")[0]
    end
    try:
        print 123, sa == 0, sa != 0
    else:
        print 123, "error", String(last_error()).split(":")[0]
    end
    try:
        print 124, sa == 0.0, sa != 0.0
    else:
        print 124, "error", String(last_error()).split(":")[0]
    end
    try:
        print 125, sa == -0.0, sa != -0.0
    else:
        print 125, "error", String(last_error()).split(":")[0]
    end
    try:
        print 126, sa == 1, sa != 1
    else:
        print 126, "error", String(last_error()).split(":")[0]
    end
    try:
        print 127, sa == 1.0, sa != 1.0
    else:
        print 127, "error", String(last_error()).split(":")[0]
    end
    try:
        print 128, sa == True, sa != True
    else:
        print 128, "error", String(last_error()).split(":")[0]
    end
    try:
        print 129, sa == False, sa != False
    else:
        print 129, "error", String(last_error()).split(":")[0]
    end
    try:
        print 130, sa == 2.5, sa != 2.5
    else:
        print 130, "error", String(last_error()).split(":")[0]
    end
    try:
        print 131, sa == -3, sa != -3
    else:
        print 131, "error", String(last_error()).split(":")[0]
    end
    try:
        print 132, sa == None, sa != None
    else:
        print 132, "error", String(last_error()).split(":")[0]
    end
    try:
        print 133, sa == "0", sa != "0"
    else:
        print 133, "error", String(last_error()).split(":")[0]
    end
    try:
        print 134, la == fa, la != fa
    else:
        print 134, "error", String(last_error()).split(":")[0]
    end
    try:
        print 135, la == ia, la != ia
    else:
        print 135, "error", String(last_error()).split(":")[0]
    end
    try:
        print 136, la == za, la != za
    else:
        print 136, "error", String(last_error()).split(":")[0]
    end
    try:
        print 137, la == ba, la != ba
    else:
        print 137, "error", String(last_error()).split(":")[0]
    end
    try:
        print 138, la == fb, la != fb
    else:
        print 138, "error", String(last_error()).split(":")[0]
    end
    try:
        print 139, la == na, la != na
    else:
        print 139, "error", String(last_error()).split(":")[0]
    end
    try:
        print 140, la == sa, la != sa
    else:
        print 140, "error", String(last_error()).split(":")[0]
    end
    try:
        print 141, la == la, la != la
    else:
        print 141, "error", String(last_error()).split(":")[0]
    end
    try:
        print 142, la == 0, la != 0
    else:
        print 142, "error", String(last_error()).split(":")[0]
    end
    try:
        print 143, la == 0.0, la != 0.0
    else:
        print 143, "error", String(last_error()).split(":")[0]
    end
    try:
        print 144, la == -0.0, la != -0.0
    else:
        print 144, "error", String(last_error()).split(":")[0]
    end
    try:
        print 145, la == 1, la != 1
    else:
        print 145, "error", String(last_error()).split(":")[0]
    end
    try:
        print 146, la == 1.0, la != 1.0
    else:
        print 146, "error", String(last_error()).split(":")[0]
    end
    try:
        print 147, la == True, la != True
    else:
        print 147, "error", String(last_error()).split(":")[0]
    end
    try:
        print 148, la == False, la != False
    else:
        print 148, "error", String(last_error()).split(":")[0]
    end
    try:
        print 149, la == 2.5, la != 2.5
    else:
        print 149, "error", String(last_error()).split(":")[0]
    end
    try:
        print 150, la == -3, la != -3
    else:
        print 150, "error", String(last_error()).split(":")[0]
    end
    try:
        print 151, la == None, la != None
    else:
        print 151, "error", String(last_error()).split(":")[0]
    end
    try:
        print 152, la == "0", la != "0"
    else:
        print 152, "error", String(last_error()).split(":")[0]
    end
    try:
        print 153, 0 == fa, 0 != fa
    else:
        print 153, "error", String(last_error()).split(":")[0]
    end
    try:
        print 154, 0 == ia, 0 != ia
    else:
        print 154, "error", String(last_error()).split(":")[0]
    end
    try:
        print 155, 0 == za, 0 != za
    else:
        print 155, "error", String(last_error()).split(":")[0]
    end
    try:
        print 156, 0 == ba, 0 != ba
    else:
        print 156, "error", String(last_error()).split(":")[0]
    end
    try:
        print 157, 0 == fb, 0 != fb
    else:
        print 157, "error", String(last_error()).split(":")[0]
    end
    try:
        print 158, 0 == na, 0 != na
    else:
        print 158, "error", String(last_error()).split(":")[0]
    end
    try:
        print 159, 0 == sa, 0 != sa
    else:
        print 159, "error", String(last_error()).split(":")[0]
    end
    try:
        print 160, 0 == la, 0 != la
    else:
        print 160, "error", String(last_error()).split(":")[0]
    end
    try:
        print 161, 0.0 == fa, 0.0 != fa
    else:
        print 161, "error", String(last_error()).split(":")[0]
    end
    try:
        print 162, 0.0 == ia, 0.0 != ia
    else:
        print 162, "error", String(last_error()).split(":")[0]
    end
    try:
        print 163, 0.0 == za, 0.0 != za
    else:
        print 163, "error", String(last_error()).split(":")[0]
    end
    try:
        print 164, 0.0 == ba, 0.0 != ba
    else:
        print 164, "error", String(last_error()).split(":")[0]
    end
    try:
        print 165, 0.0 == fb, 0.0 != fb
    else:
        print 165, "error", String(last_error()).split(":")[0]
    end
    try:
        print 166, 0.0 == na, 0.0 != na
    else:
        print 166, "error", String(last_error()).split(":")[0]
    end
    try:
        print 167, 0.0 == sa, 0.0 != sa
    else:
        print 167, "error", String(last_error()).split(":")[0]
    end
    try:
        print 168, 0.0 == la, 0.0 != la
    else:
        print 168, "error", String(last_error()).split(":")[0]
    end
    try:
        print 169, -0.0 == fa, -0.0 != fa
    else:
        print 169, "error", String(last_error()).split(":")[0]
    end
    try:
        print 170, -0.0 == ia, -0.0 != ia
    else:
        print 170, "error", String(last_error()).split(":")[0]
    end
    try:
        print 171, -0.0 == za, -0.0 != za
    else:
        print 171, "error", String(last_error()).split(":")[0]
    end
    try:
        print 172, -0.0 == ba, -0.0 != ba
    else:
        print 172, "error", String(last_error()).split(":")[0]
    end
    try:
        print 173, -0.0 == fb, -0.0 != fb
    else:
        print 173, "error", String(last_error()).split(":")[0]
    end
    try:
        print 174, -0.0 == na, -0.0 != na
    else:
        print 174, "error", String(last_error()).split(":")[0]
    end
    try:
        print 175, -0.0 == sa, -0.0 != sa
    else:
        print 175, "error", String(last_error()).split(":")[0]
    end
    try:
        print 176, -0.0 == la, -0.0 != la
    else:
        print 176, "error", String(last_error()).split(":")[0]
    end
    try:
        print 177, 1 == fa, 1 != fa
    else:
        print 177, "error", String(last_error()).split(":")[0]
    end
    try:
        print 178, 1 == ia, 1 != ia
    else:
        print 178, "error", String(last_error()).split(":")[0]
    end
    try:
        print 179, 1 == za, 1 != za
    else:
        print 179, "error", String(last_error()).split(":")[0]
    end
    try:
        print 180, 1 == ba, 1 != ba
    else:
        print 180, "error", String(last_error()).split(":")[0]
    end
    try:
        print 181, 1 == fb, 1 != fb
    else:
        print 181, "error", String(last_error()).split(":")[0]
    end
    try:
        print 182, 1 == na, 1 != na
    else:
        print 182, "error", String(last_error()).split(":")[0]
    end
    try:
        print 183, 1 == sa, 1 != sa
    else:
        print 183, "error", String(last_error()).split(":")[0]
    end
    try:
        print 184, 1 == la, 1 != la
    else:
        print 184, "error", String(last_error()).split(":")[0]
    end
    try:
        print 185, 1.0 == fa, 1.0 != fa
    else:
        print 185, "error", String(last_error()).split(":")[0]
    end
    try:
        print 186, 1.0 == ia, 1.0 != ia
    else:
        print 186, "error", String(last_error()).split(":")[0]
    end
    try:
        print 187, 1.0 == za, 1.0 != za
    else:
        print 187, "error", String(last_error()).split(":")[0]
    end
    try:
        print 188, 1.0 == ba, 1.0 != ba
    else:
        print 188, "error", String(last_error()).split(":")[0]
    end
    try:
        print 189, 1.0 == fb, 1.0 != fb
    else:
        print 189, "error", String(last_error()).split(":")[0]
    end
    try:
        print 190, 1.0 == na, 1.0 != na
    else:
        print 190, "error", String(last_error()).split(":")[0]
    end
    try:
        print 191, 1.0 == sa, 1.0 != sa
    else:
        print 191, "error", String(last_error()).split(":")[0]
    end
    try:
        print 192, 1.0 == la, 1.0 != la
    else:
        print 192, "error", String(last_error()).split(":")[0]
    end
    try:
        print 193, True == fa, True != fa
    else:
        print 193, "error", String(last_error()).split(":")[0]
    end
    try:
        print 194, True == ia, True != ia
    else:
        print 194, "error", String(last_error()).split(":")[0]
    end
    try:
        print 195, True == za, True != za
    else:
        print 195, "error", String(last_error()).split(":")[0]
    end
    try:
        print 196, True == ba, True != ba
    else:
        print 196, "error", String(last_error()).split(":")[0]
    end
    try:
        print 197, True == fb, True != fb
    else:
        print 197, "error", String(last_error()).split(":")[0]
    end
    try:
        print 198, True == na, True != na
    else:
        print 198, "error", String(last_error()).split(":")[0]
    end
    try:
        print 199, True == sa, True != sa
    else:
        print 199, "error", String(last_error()).split(":")[0]
    end
    try:
        print 200, True == la, True != la
    else:
        print 200, "error", String(last_error()).split(":")[0]
    end
    try:
        print 201, False == fa, False != fa
    else:
        print 201, "error", String(last_error()).split(":")[0]
    end
    try:
        print 202, False == ia, False != ia
    else:
        print 202, "error", String(last_error()).split(":")[0]
    end
    try:
        print 203, False == za, False != za
    else:
        print 203, "error", String(last_error()).split(":")[0]
    end
    try:
        print 204, False == ba, False != ba
    else:
        print 204, "error", String(last_error()).split(":")[0]
    end
    try:
        print 205, False == fb, False != fb
    else:
        print 205, "error", String(last_error()).split(":")[0]
    end
    try:
        print 206, False == na, False != na
    else:
        print 206, "error", String(last_error()).split(":")[0]
    end
    try:
        print 207, False == sa, False != sa
    else:
        print 207, "error", String(last_error()).split(":")[0]
    end
    try:
        print 208, False == la, False != la
    else:
        print 208, "error", String(last_error()).split(":")[0]
    end
    try:
        print 209, 2.5 == fa, 2.5 != fa
    else:
        print 209, "error", String(last_error()).split(":")[0]
    end
    try:
        print 210, 2.5 == ia, 2.5 != ia
    else:
        print 210, "error", String(last_error()).split(":")[0]
    end
    try:
        print 211, 2.5 == za, 2.5 != za
    else:
        print 211, "error", String(last_error()).split(":")[0]
    end
    try:
        print 212, 2.5 == ba, 2.5 != ba
    else:
        print 212, "error", String(last_error()).split(":")[0]
    end
    try:
        print 213, 2.5 == fb, 2.5 != fb
    else:
        print 213, "error", String(last_error()).split(":")[0]
    end
    try:
        print 214, 2.5 == na, 2.5 != na
    else:
        print 214, "error", String(last_error()).split(":")[0]
    end
    try:
        print 215, 2.5 == sa, 2.5 != sa
    else:
        print 215, "error", String(last_error()).split(":")[0]
    end
    try:
        print 216, 2.5 == la, 2.5 != la
    else:
        print 216, "error", String(last_error()).split(":")[0]
    end
    try:
        print 217, -3 == fa, -3 != fa
    else:
        print 217, "error", String(last_error()).split(":")[0]
    end
    try:
        print 218, -3 == ia, -3 != ia
    else:
        print 218, "error", String(last_error()).split(":")[0]
    end
    try:
        print 219, -3 == za, -3 != za
    else:
        print 219, "error", String(last_error()).split(":")[0]
    end
    try:
        print 220, -3 == ba, -3 != ba
    else:
        print 220, "error", String(last_error()).split(":")[0]
    end
    try:
        print 221, -3 == fb, -3 != fb
    else:
        print 221, "error", String(last_error()).split(":")[0]
    end
    try:
        print 222, -3 == na, -3 != na
    else:
        print 222, "error", String(last_error()).split(":")[0]
    end
    try:
        print 223, -3 == sa, -3 != sa
    else:
        print 223, "error", String(last_error()).split(":")[0]
    end
    try:
        print 224, -3 == la, -3 != la
    else:
        print 224, "error", String(last_error()).split(":")[0]
    end
    try:
        print 225, None == fa, None != fa
    else:
        print 225, "error", String(last_error()).split(":")[0]
    end
    try:
        print 226, None == ia, None != ia
    else:
        print 226, "error", String(last_error()).split(":")[0]
    end
    try:
        print 227, None == za, None != za
    else:
        print 227, "error", String(last_error()).split(":")[0]
    end
    try:
        print 228, None == ba, None != ba
    else:
        print 228, "error", String(last_error()).split(":")[0]
    end
    try:
        print 229, None == fb, None != fb
    else:
        print 229, "error", String(last_error()).split(":")[0]
    end
    try:
        print 230, None == na, None != na
    else:
        print 230, "error", String(last_error()).split(":")[0]
    end
    try:
        print 231, None == sa, None != sa
    else:
        print 231, "error", String(last_error()).split(":")[0]
    end
    try:
        print 232, None == la, None != la
    else:
        print 232, "error", String(last_error()).split(":")[0]
    end
    try:
        print 233, "0" == fa, "0" != fa
    else:
        print 233, "error", String(last_error()).split(":")[0]
    end
    try:
        print 234, "0" == ia, "0" != ia
    else:
        print 234, "error", String(last_error()).split(":")[0]
    end
    try:
        print 235, "0" == za, "0" != za
    else:
        print 235, "error", String(last_error()).split(":")[0]
    end
    try:
        print 236, "0" == ba, "0" != ba
    else:
        print 236, "error", String(last_error()).split(":")[0]
    end
    try:
        print 237, "0" == fb, "0" != fb
    else:
        print 237, "error", String(last_error()).split(":")[0]
    end
    try:
        print 238, "0" == na, "0" != na
    else:
        print 238, "error", String(last_error()).split(":")[0]
    end
    try:
        print 239, "0" == sa, "0" != sa
    else:
        print 239, "error", String(last_error()).split(":")[0]
    end
    try:
        print 240, "0" == la, "0" != la
    else:
        print 240, "error", String(last_error()).split(":")[0]
    end
end
call drive(1.5, 7, 0, True, 0.0, None, "x", [1])
call drive(0.0, 0, 0, False, -0.0, None, "0", [])
call guard(0.0, 0, 1)
call guard(1.5, 0, 2)
call guard(0.0, False, 3)
call guard(2.0, 2, 4)
call guard(0, 0.0, 5)
call guard(False, 0.0, 6)
call guard(1.01, -12, 7)
call guard(-0.0, 0, 8)
