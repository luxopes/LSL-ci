# Diferenciální test proti 0.10.10: Int/Bool operace (včetně typovaných
# lokálních a složených přiřazení), porovnání, String, List, Dictionary,
# Tuple, cykly. Očekávaný výstup vytvořil překladač 0.10.10; jediná
# odchylka je záměrná oprava 0.10.12 (případ 1431: (1, 2) in lst je True),
# viz tests/differential_allowed.json. Kontroluje tools/release/differential_check.py.
# Rozděleno do funkcí po 100 případech: wasm (V8) má limit lokálních proměnných na funkci.
class Box:
    function init(self, v, n, s):
        self.v = v
        self.n = n
        self.s = s
    end
end
function pick_i(x):
    if x > 0:
        return 4
    end
    return -6
end
function drive0(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r1 = it + it
        print 1, r1
    else:
        print 1, "error", String(last_error()).split(":")[0]
    end
    try:
        r2 = it + ai
        print 2, r2
    else:
        print 2, "error", String(last_error()).split(":")[0]
    end
    try:
        r3 = it + 2
        print 3, r3
    else:
        print 3, "error", String(last_error()).split(":")[0]
    end
    try:
        r4 = it + neg
        print 4, r4
    else:
        print 4, "error", String(last_error()).split(":")[0]
    end
    try:
        r5 = it + ab
        print 5, r5
    else:
        print 5, "error", String(last_error()).split(":")[0]
    end
    try:
        r6 = it + lst[1]
        print 6, r6
    else:
        print 6, "error", String(last_error()).split(":")[0]
    end
    try:
        r7 = it - it
        print 7, r7
    else:
        print 7, "error", String(last_error()).split(":")[0]
    end
    try:
        r8 = it - ai
        print 8, r8
    else:
        print 8, "error", String(last_error()).split(":")[0]
    end
    try:
        r9 = it - 2
        print 9, r9
    else:
        print 9, "error", String(last_error()).split(":")[0]
    end
    try:
        r10 = it - neg
        print 10, r10
    else:
        print 10, "error", String(last_error()).split(":")[0]
    end
    try:
        r11 = it - ab
        print 11, r11
    else:
        print 11, "error", String(last_error()).split(":")[0]
    end
    try:
        r12 = it - lst[1]
        print 12, r12
    else:
        print 12, "error", String(last_error()).split(":")[0]
    end
    try:
        r13 = it * it
        print 13, r13
    else:
        print 13, "error", String(last_error()).split(":")[0]
    end
    try:
        r14 = it * ai
        print 14, r14
    else:
        print 14, "error", String(last_error()).split(":")[0]
    end
    try:
        r15 = it * 2
        print 15, r15
    else:
        print 15, "error", String(last_error()).split(":")[0]
    end
    try:
        r16 = it * neg
        print 16, r16
    else:
        print 16, "error", String(last_error()).split(":")[0]
    end
    try:
        r17 = it * ab
        print 17, r17
    else:
        print 17, "error", String(last_error()).split(":")[0]
    end
    try:
        r18 = it * lst[1]
        print 18, r18
    else:
        print 18, "error", String(last_error()).split(":")[0]
    end
    try:
        r19 = it // it
        print 19, r19
    else:
        print 19, "error", String(last_error()).split(":")[0]
    end
    try:
        r20 = it // ai
        print 20, r20
    else:
        print 20, "error", String(last_error()).split(":")[0]
    end
    try:
        r21 = it // 2
        print 21, r21
    else:
        print 21, "error", String(last_error()).split(":")[0]
    end
    try:
        r22 = it // neg
        print 22, r22
    else:
        print 22, "error", String(last_error()).split(":")[0]
    end
    try:
        r23 = it // ab
        print 23, r23
    else:
        print 23, "error", String(last_error()).split(":")[0]
    end
    try:
        r24 = it // lst[1]
        print 24, r24
    else:
        print 24, "error", String(last_error()).split(":")[0]
    end
    try:
        r25 = it % it
        print 25, r25
    else:
        print 25, "error", String(last_error()).split(":")[0]
    end
    try:
        r26 = it % ai
        print 26, r26
    else:
        print 26, "error", String(last_error()).split(":")[0]
    end
    try:
        r27 = it % 2
        print 27, r27
    else:
        print 27, "error", String(last_error()).split(":")[0]
    end
    try:
        r28 = it % neg
        print 28, r28
    else:
        print 28, "error", String(last_error()).split(":")[0]
    end
    try:
        r29 = it % ab
        print 29, r29
    else:
        print 29, "error", String(last_error()).split(":")[0]
    end
    try:
        r30 = it % lst[1]
        print 30, r30
    else:
        print 30, "error", String(last_error()).split(":")[0]
    end
    try:
        r31 = it & it
        print 31, r31
    else:
        print 31, "error", String(last_error()).split(":")[0]
    end
    try:
        r32 = it & ai
        print 32, r32
    else:
        print 32, "error", String(last_error()).split(":")[0]
    end
    try:
        r33 = it & 2
        print 33, r33
    else:
        print 33, "error", String(last_error()).split(":")[0]
    end
    try:
        r34 = it & neg
        print 34, r34
    else:
        print 34, "error", String(last_error()).split(":")[0]
    end
    try:
        r35 = it & ab
        print 35, r35
    else:
        print 35, "error", String(last_error()).split(":")[0]
    end
    try:
        r36 = it & lst[1]
        print 36, r36
    else:
        print 36, "error", String(last_error()).split(":")[0]
    end
    try:
        r37 = it | it
        print 37, r37
    else:
        print 37, "error", String(last_error()).split(":")[0]
    end
    try:
        r38 = it | ai
        print 38, r38
    else:
        print 38, "error", String(last_error()).split(":")[0]
    end
    try:
        r39 = it | 2
        print 39, r39
    else:
        print 39, "error", String(last_error()).split(":")[0]
    end
    try:
        r40 = it | neg
        print 40, r40
    else:
        print 40, "error", String(last_error()).split(":")[0]
    end
    try:
        r41 = it | ab
        print 41, r41
    else:
        print 41, "error", String(last_error()).split(":")[0]
    end
    try:
        r42 = it | lst[1]
        print 42, r42
    else:
        print 42, "error", String(last_error()).split(":")[0]
    end
    try:
        r43 = it << it
        print 43, r43
    else:
        print 43, "error", String(last_error()).split(":")[0]
    end
    try:
        r44 = it << ai
        print 44, r44
    else:
        print 44, "error", String(last_error()).split(":")[0]
    end
    try:
        r45 = it << 2
        print 45, r45
    else:
        print 45, "error", String(last_error()).split(":")[0]
    end
    try:
        r46 = it << ab
        print 46, r46
    else:
        print 46, "error", String(last_error()).split(":")[0]
    end
    try:
        r47 = it << lst[1]
        print 47, r47
    else:
        print 47, "error", String(last_error()).split(":")[0]
    end
    try:
        r48 = it >> it
        print 48, r48
    else:
        print 48, "error", String(last_error()).split(":")[0]
    end
    try:
        r49 = it >> ai
        print 49, r49
    else:
        print 49, "error", String(last_error()).split(":")[0]
    end
    try:
        r50 = it >> 2
        print 50, r50
    else:
        print 50, "error", String(last_error()).split(":")[0]
    end
    try:
        r51 = it >> ab
        print 51, r51
    else:
        print 51, "error", String(last_error()).split(":")[0]
    end
    try:
        r52 = it >> lst[1]
        print 52, r52
    else:
        print 52, "error", String(last_error()).split(":")[0]
    end
    try:
        r53 = it ^ it
        print 53, r53
    else:
        print 53, "error", String(last_error()).split(":")[0]
    end
    try:
        r54 = it ^ ai
        print 54, r54
    else:
        print 54, "error", String(last_error()).split(":")[0]
    end
    try:
        r55 = it ^ 2
        print 55, r55
    else:
        print 55, "error", String(last_error()).split(":")[0]
    end
    try:
        r56 = it ^ ab
        print 56, r56
    else:
        print 56, "error", String(last_error()).split(":")[0]
    end
    try:
        r57 = it ^ lst[1]
        print 57, r57
    else:
        print 57, "error", String(last_error()).split(":")[0]
    end
    try:
        r58 = ai + it
        print 58, r58
    else:
        print 58, "error", String(last_error()).split(":")[0]
    end
    try:
        r59 = ai + ai
        print 59, r59
    else:
        print 59, "error", String(last_error()).split(":")[0]
    end
    try:
        r60 = ai + 2
        print 60, r60
    else:
        print 60, "error", String(last_error()).split(":")[0]
    end
    try:
        r61 = ai + neg
        print 61, r61
    else:
        print 61, "error", String(last_error()).split(":")[0]
    end
    try:
        r62 = ai + ab
        print 62, r62
    else:
        print 62, "error", String(last_error()).split(":")[0]
    end
    try:
        r63 = ai + lst[1]
        print 63, r63
    else:
        print 63, "error", String(last_error()).split(":")[0]
    end
    try:
        r64 = ai - it
        print 64, r64
    else:
        print 64, "error", String(last_error()).split(":")[0]
    end
    try:
        r65 = ai - ai
        print 65, r65
    else:
        print 65, "error", String(last_error()).split(":")[0]
    end
    try:
        r66 = ai - 2
        print 66, r66
    else:
        print 66, "error", String(last_error()).split(":")[0]
    end
    try:
        r67 = ai - neg
        print 67, r67
    else:
        print 67, "error", String(last_error()).split(":")[0]
    end
    try:
        r68 = ai - ab
        print 68, r68
    else:
        print 68, "error", String(last_error()).split(":")[0]
    end
    try:
        r69 = ai - lst[1]
        print 69, r69
    else:
        print 69, "error", String(last_error()).split(":")[0]
    end
    try:
        r70 = ai * it
        print 70, r70
    else:
        print 70, "error", String(last_error()).split(":")[0]
    end
    try:
        r71 = ai * ai
        print 71, r71
    else:
        print 71, "error", String(last_error()).split(":")[0]
    end
    try:
        r72 = ai * 2
        print 72, r72
    else:
        print 72, "error", String(last_error()).split(":")[0]
    end
    try:
        r73 = ai * neg
        print 73, r73
    else:
        print 73, "error", String(last_error()).split(":")[0]
    end
    try:
        r74 = ai * ab
        print 74, r74
    else:
        print 74, "error", String(last_error()).split(":")[0]
    end
    try:
        r75 = ai * lst[1]
        print 75, r75
    else:
        print 75, "error", String(last_error()).split(":")[0]
    end
    try:
        r76 = ai // it
        print 76, r76
    else:
        print 76, "error", String(last_error()).split(":")[0]
    end
    try:
        r77 = ai // ai
        print 77, r77
    else:
        print 77, "error", String(last_error()).split(":")[0]
    end
    try:
        r78 = ai // 2
        print 78, r78
    else:
        print 78, "error", String(last_error()).split(":")[0]
    end
    try:
        r79 = ai // neg
        print 79, r79
    else:
        print 79, "error", String(last_error()).split(":")[0]
    end
    try:
        r80 = ai // ab
        print 80, r80
    else:
        print 80, "error", String(last_error()).split(":")[0]
    end
    try:
        r81 = ai // lst[1]
        print 81, r81
    else:
        print 81, "error", String(last_error()).split(":")[0]
    end
    try:
        r82 = ai % it
        print 82, r82
    else:
        print 82, "error", String(last_error()).split(":")[0]
    end
    try:
        r83 = ai % ai
        print 83, r83
    else:
        print 83, "error", String(last_error()).split(":")[0]
    end
    try:
        r84 = ai % 2
        print 84, r84
    else:
        print 84, "error", String(last_error()).split(":")[0]
    end
    try:
        r85 = ai % neg
        print 85, r85
    else:
        print 85, "error", String(last_error()).split(":")[0]
    end
    try:
        r86 = ai % ab
        print 86, r86
    else:
        print 86, "error", String(last_error()).split(":")[0]
    end
    try:
        r87 = ai % lst[1]
        print 87, r87
    else:
        print 87, "error", String(last_error()).split(":")[0]
    end
    try:
        r88 = ai & it
        print 88, r88
    else:
        print 88, "error", String(last_error()).split(":")[0]
    end
    try:
        r89 = ai & ai
        print 89, r89
    else:
        print 89, "error", String(last_error()).split(":")[0]
    end
    try:
        r90 = ai & 2
        print 90, r90
    else:
        print 90, "error", String(last_error()).split(":")[0]
    end
    try:
        r91 = ai & neg
        print 91, r91
    else:
        print 91, "error", String(last_error()).split(":")[0]
    end
    try:
        r92 = ai & ab
        print 92, r92
    else:
        print 92, "error", String(last_error()).split(":")[0]
    end
    try:
        r93 = ai & lst[1]
        print 93, r93
    else:
        print 93, "error", String(last_error()).split(":")[0]
    end
    try:
        r94 = ai | it
        print 94, r94
    else:
        print 94, "error", String(last_error()).split(":")[0]
    end
    try:
        r95 = ai | ai
        print 95, r95
    else:
        print 95, "error", String(last_error()).split(":")[0]
    end
    try:
        r96 = ai | 2
        print 96, r96
    else:
        print 96, "error", String(last_error()).split(":")[0]
    end
    try:
        r97 = ai | neg
        print 97, r97
    else:
        print 97, "error", String(last_error()).split(":")[0]
    end
    try:
        r98 = ai | ab
        print 98, r98
    else:
        print 98, "error", String(last_error()).split(":")[0]
    end
    try:
        r99 = ai | lst[1]
        print 99, r99
    else:
        print 99, "error", String(last_error()).split(":")[0]
    end
    try:
        r100 = ai << it
        print 100, r100
    else:
        print 100, "error", String(last_error()).split(":")[0]
    end
end
function drive1(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r101 = ai << ai
        print 101, r101
    else:
        print 101, "error", String(last_error()).split(":")[0]
    end
    try:
        r102 = ai << 2
        print 102, r102
    else:
        print 102, "error", String(last_error()).split(":")[0]
    end
    try:
        r103 = ai << ab
        print 103, r103
    else:
        print 103, "error", String(last_error()).split(":")[0]
    end
    try:
        r104 = ai << lst[1]
        print 104, r104
    else:
        print 104, "error", String(last_error()).split(":")[0]
    end
    try:
        r105 = ai >> it
        print 105, r105
    else:
        print 105, "error", String(last_error()).split(":")[0]
    end
    try:
        r106 = ai >> ai
        print 106, r106
    else:
        print 106, "error", String(last_error()).split(":")[0]
    end
    try:
        r107 = ai >> 2
        print 107, r107
    else:
        print 107, "error", String(last_error()).split(":")[0]
    end
    try:
        r108 = ai >> ab
        print 108, r108
    else:
        print 108, "error", String(last_error()).split(":")[0]
    end
    try:
        r109 = ai >> lst[1]
        print 109, r109
    else:
        print 109, "error", String(last_error()).split(":")[0]
    end
    try:
        r110 = ai ^ it
        print 110, r110
    else:
        print 110, "error", String(last_error()).split(":")[0]
    end
    try:
        r111 = ai ^ ai
        print 111, r111
    else:
        print 111, "error", String(last_error()).split(":")[0]
    end
    try:
        r112 = ai ^ 2
        print 112, r112
    else:
        print 112, "error", String(last_error()).split(":")[0]
    end
    try:
        r113 = ai ^ ab
        print 113, r113
    else:
        print 113, "error", String(last_error()).split(":")[0]
    end
    try:
        r114 = ai ^ lst[1]
        print 114, r114
    else:
        print 114, "error", String(last_error()).split(":")[0]
    end
    try:
        r115 = ab + it
        print 115, r115
    else:
        print 115, "error", String(last_error()).split(":")[0]
    end
    try:
        r116 = ab + ai
        print 116, r116
    else:
        print 116, "error", String(last_error()).split(":")[0]
    end
    try:
        r117 = ab + 2
        print 117, r117
    else:
        print 117, "error", String(last_error()).split(":")[0]
    end
    try:
        r118 = ab + neg
        print 118, r118
    else:
        print 118, "error", String(last_error()).split(":")[0]
    end
    try:
        r119 = ab + ab
        print 119, r119
    else:
        print 119, "error", String(last_error()).split(":")[0]
    end
    try:
        r120 = ab + lst[1]
        print 120, r120
    else:
        print 120, "error", String(last_error()).split(":")[0]
    end
    try:
        r121 = ab - it
        print 121, r121
    else:
        print 121, "error", String(last_error()).split(":")[0]
    end
    try:
        r122 = ab - ai
        print 122, r122
    else:
        print 122, "error", String(last_error()).split(":")[0]
    end
    try:
        r123 = ab - 2
        print 123, r123
    else:
        print 123, "error", String(last_error()).split(":")[0]
    end
    try:
        r124 = ab - neg
        print 124, r124
    else:
        print 124, "error", String(last_error()).split(":")[0]
    end
    try:
        r125 = ab - ab
        print 125, r125
    else:
        print 125, "error", String(last_error()).split(":")[0]
    end
    try:
        r126 = ab - lst[1]
        print 126, r126
    else:
        print 126, "error", String(last_error()).split(":")[0]
    end
    try:
        r127 = ab * it
        print 127, r127
    else:
        print 127, "error", String(last_error()).split(":")[0]
    end
    try:
        r128 = ab * ai
        print 128, r128
    else:
        print 128, "error", String(last_error()).split(":")[0]
    end
    try:
        r129 = ab * 2
        print 129, r129
    else:
        print 129, "error", String(last_error()).split(":")[0]
    end
    try:
        r130 = ab * neg
        print 130, r130
    else:
        print 130, "error", String(last_error()).split(":")[0]
    end
    try:
        r131 = ab * ab
        print 131, r131
    else:
        print 131, "error", String(last_error()).split(":")[0]
    end
    try:
        r132 = ab * lst[1]
        print 132, r132
    else:
        print 132, "error", String(last_error()).split(":")[0]
    end
    try:
        r133 = ab // it
        print 133, r133
    else:
        print 133, "error", String(last_error()).split(":")[0]
    end
    try:
        r134 = ab // ai
        print 134, r134
    else:
        print 134, "error", String(last_error()).split(":")[0]
    end
    try:
        r135 = ab // 2
        print 135, r135
    else:
        print 135, "error", String(last_error()).split(":")[0]
    end
    try:
        r136 = ab // neg
        print 136, r136
    else:
        print 136, "error", String(last_error()).split(":")[0]
    end
    try:
        r137 = ab // ab
        print 137, r137
    else:
        print 137, "error", String(last_error()).split(":")[0]
    end
    try:
        r138 = ab // lst[1]
        print 138, r138
    else:
        print 138, "error", String(last_error()).split(":")[0]
    end
    try:
        r139 = ab % it
        print 139, r139
    else:
        print 139, "error", String(last_error()).split(":")[0]
    end
    try:
        r140 = ab % ai
        print 140, r140
    else:
        print 140, "error", String(last_error()).split(":")[0]
    end
    try:
        r141 = ab % 2
        print 141, r141
    else:
        print 141, "error", String(last_error()).split(":")[0]
    end
    try:
        r142 = ab % neg
        print 142, r142
    else:
        print 142, "error", String(last_error()).split(":")[0]
    end
    try:
        r143 = ab % ab
        print 143, r143
    else:
        print 143, "error", String(last_error()).split(":")[0]
    end
    try:
        r144 = ab % lst[1]
        print 144, r144
    else:
        print 144, "error", String(last_error()).split(":")[0]
    end
    try:
        r145 = ab & it
        print 145, r145
    else:
        print 145, "error", String(last_error()).split(":")[0]
    end
    try:
        r146 = ab & ai
        print 146, r146
    else:
        print 146, "error", String(last_error()).split(":")[0]
    end
    try:
        r147 = ab & 2
        print 147, r147
    else:
        print 147, "error", String(last_error()).split(":")[0]
    end
    try:
        r148 = ab & neg
        print 148, r148
    else:
        print 148, "error", String(last_error()).split(":")[0]
    end
    try:
        r149 = ab & ab
        print 149, r149
    else:
        print 149, "error", String(last_error()).split(":")[0]
    end
    try:
        r150 = ab & lst[1]
        print 150, r150
    else:
        print 150, "error", String(last_error()).split(":")[0]
    end
    try:
        r151 = ab | it
        print 151, r151
    else:
        print 151, "error", String(last_error()).split(":")[0]
    end
    try:
        r152 = ab | ai
        print 152, r152
    else:
        print 152, "error", String(last_error()).split(":")[0]
    end
    try:
        r153 = ab | 2
        print 153, r153
    else:
        print 153, "error", String(last_error()).split(":")[0]
    end
    try:
        r154 = ab | neg
        print 154, r154
    else:
        print 154, "error", String(last_error()).split(":")[0]
    end
    try:
        r155 = ab | ab
        print 155, r155
    else:
        print 155, "error", String(last_error()).split(":")[0]
    end
    try:
        r156 = ab | lst[1]
        print 156, r156
    else:
        print 156, "error", String(last_error()).split(":")[0]
    end
    try:
        r157 = ab << it
        print 157, r157
    else:
        print 157, "error", String(last_error()).split(":")[0]
    end
    try:
        r158 = ab << ai
        print 158, r158
    else:
        print 158, "error", String(last_error()).split(":")[0]
    end
    try:
        r159 = ab << 2
        print 159, r159
    else:
        print 159, "error", String(last_error()).split(":")[0]
    end
    try:
        r160 = ab << ab
        print 160, r160
    else:
        print 160, "error", String(last_error()).split(":")[0]
    end
    try:
        r161 = ab << lst[1]
        print 161, r161
    else:
        print 161, "error", String(last_error()).split(":")[0]
    end
    try:
        r162 = ab >> it
        print 162, r162
    else:
        print 162, "error", String(last_error()).split(":")[0]
    end
    try:
        r163 = ab >> ai
        print 163, r163
    else:
        print 163, "error", String(last_error()).split(":")[0]
    end
    try:
        r164 = ab >> 2
        print 164, r164
    else:
        print 164, "error", String(last_error()).split(":")[0]
    end
    try:
        r165 = ab >> ab
        print 165, r165
    else:
        print 165, "error", String(last_error()).split(":")[0]
    end
    try:
        r166 = ab >> lst[1]
        print 166, r166
    else:
        print 166, "error", String(last_error()).split(":")[0]
    end
    try:
        r167 = ab ^ it
        print 167, r167
    else:
        print 167, "error", String(last_error()).split(":")[0]
    end
    try:
        r168 = ab ^ ai
        print 168, r168
    else:
        print 168, "error", String(last_error()).split(":")[0]
    end
    try:
        r169 = ab ^ 2
        print 169, r169
    else:
        print 169, "error", String(last_error()).split(":")[0]
    end
    try:
        r170 = ab ^ ab
        print 170, r170
    else:
        print 170, "error", String(last_error()).split(":")[0]
    end
    try:
        r171 = ab ^ lst[1]
        print 171, r171
    else:
        print 171, "error", String(last_error()).split(":")[0]
    end
    try:
        r172 = 7 + it
        print 172, r172
    else:
        print 172, "error", String(last_error()).split(":")[0]
    end
    try:
        r173 = 7 + ai
        print 173, r173
    else:
        print 173, "error", String(last_error()).split(":")[0]
    end
    try:
        r174 = 7 + 2
        print 174, r174
    else:
        print 174, "error", String(last_error()).split(":")[0]
    end
    try:
        r175 = 7 + neg
        print 175, r175
    else:
        print 175, "error", String(last_error()).split(":")[0]
    end
    try:
        r176 = 7 + ab
        print 176, r176
    else:
        print 176, "error", String(last_error()).split(":")[0]
    end
    try:
        r177 = 7 + lst[1]
        print 177, r177
    else:
        print 177, "error", String(last_error()).split(":")[0]
    end
    try:
        r178 = 7 - it
        print 178, r178
    else:
        print 178, "error", String(last_error()).split(":")[0]
    end
    try:
        r179 = 7 - ai
        print 179, r179
    else:
        print 179, "error", String(last_error()).split(":")[0]
    end
    try:
        r180 = 7 - 2
        print 180, r180
    else:
        print 180, "error", String(last_error()).split(":")[0]
    end
    try:
        r181 = 7 - neg
        print 181, r181
    else:
        print 181, "error", String(last_error()).split(":")[0]
    end
    try:
        r182 = 7 - ab
        print 182, r182
    else:
        print 182, "error", String(last_error()).split(":")[0]
    end
    try:
        r183 = 7 - lst[1]
        print 183, r183
    else:
        print 183, "error", String(last_error()).split(":")[0]
    end
    try:
        r184 = 7 * it
        print 184, r184
    else:
        print 184, "error", String(last_error()).split(":")[0]
    end
    try:
        r185 = 7 * ai
        print 185, r185
    else:
        print 185, "error", String(last_error()).split(":")[0]
    end
    try:
        r186 = 7 * 2
        print 186, r186
    else:
        print 186, "error", String(last_error()).split(":")[0]
    end
    try:
        r187 = 7 * neg
        print 187, r187
    else:
        print 187, "error", String(last_error()).split(":")[0]
    end
    try:
        r188 = 7 * ab
        print 188, r188
    else:
        print 188, "error", String(last_error()).split(":")[0]
    end
    try:
        r189 = 7 * lst[1]
        print 189, r189
    else:
        print 189, "error", String(last_error()).split(":")[0]
    end
    try:
        r190 = 7 // it
        print 190, r190
    else:
        print 190, "error", String(last_error()).split(":")[0]
    end
    try:
        r191 = 7 // ai
        print 191, r191
    else:
        print 191, "error", String(last_error()).split(":")[0]
    end
    try:
        r192 = 7 // 2
        print 192, r192
    else:
        print 192, "error", String(last_error()).split(":")[0]
    end
    try:
        r193 = 7 // neg
        print 193, r193
    else:
        print 193, "error", String(last_error()).split(":")[0]
    end
    try:
        r194 = 7 // ab
        print 194, r194
    else:
        print 194, "error", String(last_error()).split(":")[0]
    end
    try:
        r195 = 7 // lst[1]
        print 195, r195
    else:
        print 195, "error", String(last_error()).split(":")[0]
    end
    try:
        r196 = 7 % it
        print 196, r196
    else:
        print 196, "error", String(last_error()).split(":")[0]
    end
    try:
        r197 = 7 % ai
        print 197, r197
    else:
        print 197, "error", String(last_error()).split(":")[0]
    end
    try:
        r198 = 7 % 2
        print 198, r198
    else:
        print 198, "error", String(last_error()).split(":")[0]
    end
    try:
        r199 = 7 % neg
        print 199, r199
    else:
        print 199, "error", String(last_error()).split(":")[0]
    end
    try:
        r200 = 7 % ab
        print 200, r200
    else:
        print 200, "error", String(last_error()).split(":")[0]
    end
end
function drive2(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r201 = 7 % lst[1]
        print 201, r201
    else:
        print 201, "error", String(last_error()).split(":")[0]
    end
    try:
        r202 = 7 & it
        print 202, r202
    else:
        print 202, "error", String(last_error()).split(":")[0]
    end
    try:
        r203 = 7 & ai
        print 203, r203
    else:
        print 203, "error", String(last_error()).split(":")[0]
    end
    try:
        r204 = 7 & 2
        print 204, r204
    else:
        print 204, "error", String(last_error()).split(":")[0]
    end
    try:
        r205 = 7 & neg
        print 205, r205
    else:
        print 205, "error", String(last_error()).split(":")[0]
    end
    try:
        r206 = 7 & ab
        print 206, r206
    else:
        print 206, "error", String(last_error()).split(":")[0]
    end
    try:
        r207 = 7 & lst[1]
        print 207, r207
    else:
        print 207, "error", String(last_error()).split(":")[0]
    end
    try:
        r208 = 7 | it
        print 208, r208
    else:
        print 208, "error", String(last_error()).split(":")[0]
    end
    try:
        r209 = 7 | ai
        print 209, r209
    else:
        print 209, "error", String(last_error()).split(":")[0]
    end
    try:
        r210 = 7 | 2
        print 210, r210
    else:
        print 210, "error", String(last_error()).split(":")[0]
    end
    try:
        r211 = 7 | neg
        print 211, r211
    else:
        print 211, "error", String(last_error()).split(":")[0]
    end
    try:
        r212 = 7 | ab
        print 212, r212
    else:
        print 212, "error", String(last_error()).split(":")[0]
    end
    try:
        r213 = 7 | lst[1]
        print 213, r213
    else:
        print 213, "error", String(last_error()).split(":")[0]
    end
    try:
        r214 = 7 << it
        print 214, r214
    else:
        print 214, "error", String(last_error()).split(":")[0]
    end
    try:
        r215 = 7 << ai
        print 215, r215
    else:
        print 215, "error", String(last_error()).split(":")[0]
    end
    try:
        r216 = 7 << 2
        print 216, r216
    else:
        print 216, "error", String(last_error()).split(":")[0]
    end
    try:
        r217 = 7 << ab
        print 217, r217
    else:
        print 217, "error", String(last_error()).split(":")[0]
    end
    try:
        r218 = 7 << lst[1]
        print 218, r218
    else:
        print 218, "error", String(last_error()).split(":")[0]
    end
    try:
        r219 = 7 >> it
        print 219, r219
    else:
        print 219, "error", String(last_error()).split(":")[0]
    end
    try:
        r220 = 7 >> ai
        print 220, r220
    else:
        print 220, "error", String(last_error()).split(":")[0]
    end
    try:
        r221 = 7 >> 2
        print 221, r221
    else:
        print 221, "error", String(last_error()).split(":")[0]
    end
    try:
        r222 = 7 >> ab
        print 222, r222
    else:
        print 222, "error", String(last_error()).split(":")[0]
    end
    try:
        r223 = 7 >> lst[1]
        print 223, r223
    else:
        print 223, "error", String(last_error()).split(":")[0]
    end
    try:
        r224 = 7 ^ it
        print 224, r224
    else:
        print 224, "error", String(last_error()).split(":")[0]
    end
    try:
        r225 = 7 ^ ai
        print 225, r225
    else:
        print 225, "error", String(last_error()).split(":")[0]
    end
    try:
        r226 = 7 ^ 2
        print 226, r226
    else:
        print 226, "error", String(last_error()).split(":")[0]
    end
    try:
        r227 = 7 ^ ab
        print 227, r227
    else:
        print 227, "error", String(last_error()).split(":")[0]
    end
    try:
        r228 = 7 ^ lst[1]
        print 228, r228
    else:
        print 228, "error", String(last_error()).split(":")[0]
    end
    try:
        r229 = -3 + it
        print 229, r229
    else:
        print 229, "error", String(last_error()).split(":")[0]
    end
    try:
        r230 = -3 + ai
        print 230, r230
    else:
        print 230, "error", String(last_error()).split(":")[0]
    end
    try:
        r231 = -3 + 2
        print 231, r231
    else:
        print 231, "error", String(last_error()).split(":")[0]
    end
    try:
        r232 = -3 + neg
        print 232, r232
    else:
        print 232, "error", String(last_error()).split(":")[0]
    end
    try:
        r233 = -3 + ab
        print 233, r233
    else:
        print 233, "error", String(last_error()).split(":")[0]
    end
    try:
        r234 = -3 + lst[1]
        print 234, r234
    else:
        print 234, "error", String(last_error()).split(":")[0]
    end
    try:
        r235 = -3 - it
        print 235, r235
    else:
        print 235, "error", String(last_error()).split(":")[0]
    end
    try:
        r236 = -3 - ai
        print 236, r236
    else:
        print 236, "error", String(last_error()).split(":")[0]
    end
    try:
        r237 = -3 - 2
        print 237, r237
    else:
        print 237, "error", String(last_error()).split(":")[0]
    end
    try:
        r238 = -3 - neg
        print 238, r238
    else:
        print 238, "error", String(last_error()).split(":")[0]
    end
    try:
        r239 = -3 - ab
        print 239, r239
    else:
        print 239, "error", String(last_error()).split(":")[0]
    end
    try:
        r240 = -3 - lst[1]
        print 240, r240
    else:
        print 240, "error", String(last_error()).split(":")[0]
    end
    try:
        r241 = -3 * it
        print 241, r241
    else:
        print 241, "error", String(last_error()).split(":")[0]
    end
    try:
        r242 = -3 * ai
        print 242, r242
    else:
        print 242, "error", String(last_error()).split(":")[0]
    end
    try:
        r243 = -3 * 2
        print 243, r243
    else:
        print 243, "error", String(last_error()).split(":")[0]
    end
    try:
        r244 = -3 * neg
        print 244, r244
    else:
        print 244, "error", String(last_error()).split(":")[0]
    end
    try:
        r245 = -3 * ab
        print 245, r245
    else:
        print 245, "error", String(last_error()).split(":")[0]
    end
    try:
        r246 = -3 * lst[1]
        print 246, r246
    else:
        print 246, "error", String(last_error()).split(":")[0]
    end
    try:
        r247 = -3 // it
        print 247, r247
    else:
        print 247, "error", String(last_error()).split(":")[0]
    end
    try:
        r248 = -3 // ai
        print 248, r248
    else:
        print 248, "error", String(last_error()).split(":")[0]
    end
    try:
        r249 = -3 // 2
        print 249, r249
    else:
        print 249, "error", String(last_error()).split(":")[0]
    end
    try:
        r250 = -3 // neg
        print 250, r250
    else:
        print 250, "error", String(last_error()).split(":")[0]
    end
    try:
        r251 = -3 // ab
        print 251, r251
    else:
        print 251, "error", String(last_error()).split(":")[0]
    end
    try:
        r252 = -3 // lst[1]
        print 252, r252
    else:
        print 252, "error", String(last_error()).split(":")[0]
    end
    try:
        r253 = -3 % it
        print 253, r253
    else:
        print 253, "error", String(last_error()).split(":")[0]
    end
    try:
        r254 = -3 % ai
        print 254, r254
    else:
        print 254, "error", String(last_error()).split(":")[0]
    end
    try:
        r255 = -3 % 2
        print 255, r255
    else:
        print 255, "error", String(last_error()).split(":")[0]
    end
    try:
        r256 = -3 % neg
        print 256, r256
    else:
        print 256, "error", String(last_error()).split(":")[0]
    end
    try:
        r257 = -3 % ab
        print 257, r257
    else:
        print 257, "error", String(last_error()).split(":")[0]
    end
    try:
        r258 = -3 % lst[1]
        print 258, r258
    else:
        print 258, "error", String(last_error()).split(":")[0]
    end
    try:
        r259 = -3 & it
        print 259, r259
    else:
        print 259, "error", String(last_error()).split(":")[0]
    end
    try:
        r260 = -3 & ai
        print 260, r260
    else:
        print 260, "error", String(last_error()).split(":")[0]
    end
    try:
        r261 = -3 & 2
        print 261, r261
    else:
        print 261, "error", String(last_error()).split(":")[0]
    end
    try:
        r262 = -3 & neg
        print 262, r262
    else:
        print 262, "error", String(last_error()).split(":")[0]
    end
    try:
        r263 = -3 & ab
        print 263, r263
    else:
        print 263, "error", String(last_error()).split(":")[0]
    end
    try:
        r264 = -3 & lst[1]
        print 264, r264
    else:
        print 264, "error", String(last_error()).split(":")[0]
    end
    try:
        r265 = -3 | it
        print 265, r265
    else:
        print 265, "error", String(last_error()).split(":")[0]
    end
    try:
        r266 = -3 | ai
        print 266, r266
    else:
        print 266, "error", String(last_error()).split(":")[0]
    end
    try:
        r267 = -3 | 2
        print 267, r267
    else:
        print 267, "error", String(last_error()).split(":")[0]
    end
    try:
        r268 = -3 | neg
        print 268, r268
    else:
        print 268, "error", String(last_error()).split(":")[0]
    end
    try:
        r269 = -3 | ab
        print 269, r269
    else:
        print 269, "error", String(last_error()).split(":")[0]
    end
    try:
        r270 = -3 | lst[1]
        print 270, r270
    else:
        print 270, "error", String(last_error()).split(":")[0]
    end
    try:
        r271 = -3 << it
        print 271, r271
    else:
        print 271, "error", String(last_error()).split(":")[0]
    end
    try:
        r272 = -3 << ai
        print 272, r272
    else:
        print 272, "error", String(last_error()).split(":")[0]
    end
    try:
        r273 = -3 << 2
        print 273, r273
    else:
        print 273, "error", String(last_error()).split(":")[0]
    end
    try:
        r274 = -3 << ab
        print 274, r274
    else:
        print 274, "error", String(last_error()).split(":")[0]
    end
    try:
        r275 = -3 << lst[1]
        print 275, r275
    else:
        print 275, "error", String(last_error()).split(":")[0]
    end
    try:
        r276 = -3 >> it
        print 276, r276
    else:
        print 276, "error", String(last_error()).split(":")[0]
    end
    try:
        r277 = -3 >> ai
        print 277, r277
    else:
        print 277, "error", String(last_error()).split(":")[0]
    end
    try:
        r278 = -3 >> 2
        print 278, r278
    else:
        print 278, "error", String(last_error()).split(":")[0]
    end
    try:
        r279 = -3 >> ab
        print 279, r279
    else:
        print 279, "error", String(last_error()).split(":")[0]
    end
    try:
        r280 = -3 >> lst[1]
        print 280, r280
    else:
        print 280, "error", String(last_error()).split(":")[0]
    end
    try:
        r281 = -3 ^ it
        print 281, r281
    else:
        print 281, "error", String(last_error()).split(":")[0]
    end
    try:
        r282 = -3 ^ ai
        print 282, r282
    else:
        print 282, "error", String(last_error()).split(":")[0]
    end
    try:
        r283 = -3 ^ 2
        print 283, r283
    else:
        print 283, "error", String(last_error()).split(":")[0]
    end
    try:
        r284 = -3 ^ ab
        print 284, r284
    else:
        print 284, "error", String(last_error()).split(":")[0]
    end
    try:
        r285 = -3 ^ lst[1]
        print 285, r285
    else:
        print 285, "error", String(last_error()).split(":")[0]
    end
    try:
        r286 = big + it
        print 286, r286
    else:
        print 286, "error", String(last_error()).split(":")[0]
    end
    try:
        r287 = big + ai
        print 287, r287
    else:
        print 287, "error", String(last_error()).split(":")[0]
    end
    try:
        r288 = big + 2
        print 288, r288
    else:
        print 288, "error", String(last_error()).split(":")[0]
    end
    try:
        r289 = big + neg
        print 289, r289
    else:
        print 289, "error", String(last_error()).split(":")[0]
    end
    try:
        r290 = big + ab
        print 290, r290
    else:
        print 290, "error", String(last_error()).split(":")[0]
    end
    try:
        r291 = big + lst[1]
        print 291, r291
    else:
        print 291, "error", String(last_error()).split(":")[0]
    end
    try:
        r292 = big - it
        print 292, r292
    else:
        print 292, "error", String(last_error()).split(":")[0]
    end
    try:
        r293 = big - ai
        print 293, r293
    else:
        print 293, "error", String(last_error()).split(":")[0]
    end
    try:
        r294 = big - 2
        print 294, r294
    else:
        print 294, "error", String(last_error()).split(":")[0]
    end
    try:
        r295 = big - neg
        print 295, r295
    else:
        print 295, "error", String(last_error()).split(":")[0]
    end
    try:
        r296 = big - ab
        print 296, r296
    else:
        print 296, "error", String(last_error()).split(":")[0]
    end
    try:
        r297 = big - lst[1]
        print 297, r297
    else:
        print 297, "error", String(last_error()).split(":")[0]
    end
    try:
        r298 = big * it
        print 298, r298
    else:
        print 298, "error", String(last_error()).split(":")[0]
    end
    try:
        r299 = big * ai
        print 299, r299
    else:
        print 299, "error", String(last_error()).split(":")[0]
    end
    try:
        r300 = big * 2
        print 300, r300
    else:
        print 300, "error", String(last_error()).split(":")[0]
    end
end
function drive3(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r301 = big * neg
        print 301, r301
    else:
        print 301, "error", String(last_error()).split(":")[0]
    end
    try:
        r302 = big * ab
        print 302, r302
    else:
        print 302, "error", String(last_error()).split(":")[0]
    end
    try:
        r303 = big * lst[1]
        print 303, r303
    else:
        print 303, "error", String(last_error()).split(":")[0]
    end
    try:
        r304 = big // it
        print 304, r304
    else:
        print 304, "error", String(last_error()).split(":")[0]
    end
    try:
        r305 = big // ai
        print 305, r305
    else:
        print 305, "error", String(last_error()).split(":")[0]
    end
    try:
        r306 = big // 2
        print 306, r306
    else:
        print 306, "error", String(last_error()).split(":")[0]
    end
    try:
        r307 = big // neg
        print 307, r307
    else:
        print 307, "error", String(last_error()).split(":")[0]
    end
    try:
        r308 = big // ab
        print 308, r308
    else:
        print 308, "error", String(last_error()).split(":")[0]
    end
    try:
        r309 = big // lst[1]
        print 309, r309
    else:
        print 309, "error", String(last_error()).split(":")[0]
    end
    try:
        r310 = big % it
        print 310, r310
    else:
        print 310, "error", String(last_error()).split(":")[0]
    end
    try:
        r311 = big % ai
        print 311, r311
    else:
        print 311, "error", String(last_error()).split(":")[0]
    end
    try:
        r312 = big % 2
        print 312, r312
    else:
        print 312, "error", String(last_error()).split(":")[0]
    end
    try:
        r313 = big % neg
        print 313, r313
    else:
        print 313, "error", String(last_error()).split(":")[0]
    end
    try:
        r314 = big % ab
        print 314, r314
    else:
        print 314, "error", String(last_error()).split(":")[0]
    end
    try:
        r315 = big % lst[1]
        print 315, r315
    else:
        print 315, "error", String(last_error()).split(":")[0]
    end
    try:
        r316 = big & it
        print 316, r316
    else:
        print 316, "error", String(last_error()).split(":")[0]
    end
    try:
        r317 = big & ai
        print 317, r317
    else:
        print 317, "error", String(last_error()).split(":")[0]
    end
    try:
        r318 = big & 2
        print 318, r318
    else:
        print 318, "error", String(last_error()).split(":")[0]
    end
    try:
        r319 = big & neg
        print 319, r319
    else:
        print 319, "error", String(last_error()).split(":")[0]
    end
    try:
        r320 = big & ab
        print 320, r320
    else:
        print 320, "error", String(last_error()).split(":")[0]
    end
    try:
        r321 = big & lst[1]
        print 321, r321
    else:
        print 321, "error", String(last_error()).split(":")[0]
    end
    try:
        r322 = big | it
        print 322, r322
    else:
        print 322, "error", String(last_error()).split(":")[0]
    end
    try:
        r323 = big | ai
        print 323, r323
    else:
        print 323, "error", String(last_error()).split(":")[0]
    end
    try:
        r324 = big | 2
        print 324, r324
    else:
        print 324, "error", String(last_error()).split(":")[0]
    end
    try:
        r325 = big | neg
        print 325, r325
    else:
        print 325, "error", String(last_error()).split(":")[0]
    end
    try:
        r326 = big | ab
        print 326, r326
    else:
        print 326, "error", String(last_error()).split(":")[0]
    end
    try:
        r327 = big | lst[1]
        print 327, r327
    else:
        print 327, "error", String(last_error()).split(":")[0]
    end
    try:
        r328 = big << it
        print 328, r328
    else:
        print 328, "error", String(last_error()).split(":")[0]
    end
    try:
        r329 = big << ai
        print 329, r329
    else:
        print 329, "error", String(last_error()).split(":")[0]
    end
    try:
        r330 = big << 2
        print 330, r330
    else:
        print 330, "error", String(last_error()).split(":")[0]
    end
    try:
        r331 = big << ab
        print 331, r331
    else:
        print 331, "error", String(last_error()).split(":")[0]
    end
    try:
        r332 = big << lst[1]
        print 332, r332
    else:
        print 332, "error", String(last_error()).split(":")[0]
    end
    try:
        r333 = big >> it
        print 333, r333
    else:
        print 333, "error", String(last_error()).split(":")[0]
    end
    try:
        r334 = big >> ai
        print 334, r334
    else:
        print 334, "error", String(last_error()).split(":")[0]
    end
    try:
        r335 = big >> 2
        print 335, r335
    else:
        print 335, "error", String(last_error()).split(":")[0]
    end
    try:
        r336 = big >> ab
        print 336, r336
    else:
        print 336, "error", String(last_error()).split(":")[0]
    end
    try:
        r337 = big >> lst[1]
        print 337, r337
    else:
        print 337, "error", String(last_error()).split(":")[0]
    end
    try:
        r338 = big ^ it
        print 338, r338
    else:
        print 338, "error", String(last_error()).split(":")[0]
    end
    try:
        r339 = big ^ ai
        print 339, r339
    else:
        print 339, "error", String(last_error()).split(":")[0]
    end
    try:
        r340 = big ^ 2
        print 340, r340
    else:
        print 340, "error", String(last_error()).split(":")[0]
    end
    try:
        r341 = big ^ ab
        print 341, r341
    else:
        print 341, "error", String(last_error()).split(":")[0]
    end
    try:
        r342 = big ^ lst[1]
        print 342, r342
    else:
        print 342, "error", String(last_error()).split(":")[0]
    end
    try:
        r343 = neg + it
        print 343, r343
    else:
        print 343, "error", String(last_error()).split(":")[0]
    end
    try:
        r344 = neg + ai
        print 344, r344
    else:
        print 344, "error", String(last_error()).split(":")[0]
    end
    try:
        r345 = neg + 2
        print 345, r345
    else:
        print 345, "error", String(last_error()).split(":")[0]
    end
    try:
        r346 = neg + neg
        print 346, r346
    else:
        print 346, "error", String(last_error()).split(":")[0]
    end
    try:
        r347 = neg + ab
        print 347, r347
    else:
        print 347, "error", String(last_error()).split(":")[0]
    end
    try:
        r348 = neg + lst[1]
        print 348, r348
    else:
        print 348, "error", String(last_error()).split(":")[0]
    end
    try:
        r349 = neg - it
        print 349, r349
    else:
        print 349, "error", String(last_error()).split(":")[0]
    end
    try:
        r350 = neg - ai
        print 350, r350
    else:
        print 350, "error", String(last_error()).split(":")[0]
    end
    try:
        r351 = neg - 2
        print 351, r351
    else:
        print 351, "error", String(last_error()).split(":")[0]
    end
    try:
        r352 = neg - neg
        print 352, r352
    else:
        print 352, "error", String(last_error()).split(":")[0]
    end
    try:
        r353 = neg - ab
        print 353, r353
    else:
        print 353, "error", String(last_error()).split(":")[0]
    end
    try:
        r354 = neg - lst[1]
        print 354, r354
    else:
        print 354, "error", String(last_error()).split(":")[0]
    end
    try:
        r355 = neg * it
        print 355, r355
    else:
        print 355, "error", String(last_error()).split(":")[0]
    end
    try:
        r356 = neg * ai
        print 356, r356
    else:
        print 356, "error", String(last_error()).split(":")[0]
    end
    try:
        r357 = neg * 2
        print 357, r357
    else:
        print 357, "error", String(last_error()).split(":")[0]
    end
    try:
        r358 = neg * neg
        print 358, r358
    else:
        print 358, "error", String(last_error()).split(":")[0]
    end
    try:
        r359 = neg * ab
        print 359, r359
    else:
        print 359, "error", String(last_error()).split(":")[0]
    end
    try:
        r360 = neg * lst[1]
        print 360, r360
    else:
        print 360, "error", String(last_error()).split(":")[0]
    end
    try:
        r361 = neg // it
        print 361, r361
    else:
        print 361, "error", String(last_error()).split(":")[0]
    end
    try:
        r362 = neg // ai
        print 362, r362
    else:
        print 362, "error", String(last_error()).split(":")[0]
    end
    try:
        r363 = neg // 2
        print 363, r363
    else:
        print 363, "error", String(last_error()).split(":")[0]
    end
    try:
        r364 = neg // neg
        print 364, r364
    else:
        print 364, "error", String(last_error()).split(":")[0]
    end
    try:
        r365 = neg // ab
        print 365, r365
    else:
        print 365, "error", String(last_error()).split(":")[0]
    end
    try:
        r366 = neg // lst[1]
        print 366, r366
    else:
        print 366, "error", String(last_error()).split(":")[0]
    end
    try:
        r367 = neg % it
        print 367, r367
    else:
        print 367, "error", String(last_error()).split(":")[0]
    end
    try:
        r368 = neg % ai
        print 368, r368
    else:
        print 368, "error", String(last_error()).split(":")[0]
    end
    try:
        r369 = neg % 2
        print 369, r369
    else:
        print 369, "error", String(last_error()).split(":")[0]
    end
    try:
        r370 = neg % neg
        print 370, r370
    else:
        print 370, "error", String(last_error()).split(":")[0]
    end
    try:
        r371 = neg % ab
        print 371, r371
    else:
        print 371, "error", String(last_error()).split(":")[0]
    end
    try:
        r372 = neg % lst[1]
        print 372, r372
    else:
        print 372, "error", String(last_error()).split(":")[0]
    end
    try:
        r373 = neg & it
        print 373, r373
    else:
        print 373, "error", String(last_error()).split(":")[0]
    end
    try:
        r374 = neg & ai
        print 374, r374
    else:
        print 374, "error", String(last_error()).split(":")[0]
    end
    try:
        r375 = neg & 2
        print 375, r375
    else:
        print 375, "error", String(last_error()).split(":")[0]
    end
    try:
        r376 = neg & neg
        print 376, r376
    else:
        print 376, "error", String(last_error()).split(":")[0]
    end
    try:
        r377 = neg & ab
        print 377, r377
    else:
        print 377, "error", String(last_error()).split(":")[0]
    end
    try:
        r378 = neg & lst[1]
        print 378, r378
    else:
        print 378, "error", String(last_error()).split(":")[0]
    end
    try:
        r379 = neg | it
        print 379, r379
    else:
        print 379, "error", String(last_error()).split(":")[0]
    end
    try:
        r380 = neg | ai
        print 380, r380
    else:
        print 380, "error", String(last_error()).split(":")[0]
    end
    try:
        r381 = neg | 2
        print 381, r381
    else:
        print 381, "error", String(last_error()).split(":")[0]
    end
    try:
        r382 = neg | neg
        print 382, r382
    else:
        print 382, "error", String(last_error()).split(":")[0]
    end
    try:
        r383 = neg | ab
        print 383, r383
    else:
        print 383, "error", String(last_error()).split(":")[0]
    end
    try:
        r384 = neg | lst[1]
        print 384, r384
    else:
        print 384, "error", String(last_error()).split(":")[0]
    end
    try:
        r385 = neg << it
        print 385, r385
    else:
        print 385, "error", String(last_error()).split(":")[0]
    end
    try:
        r386 = neg << ai
        print 386, r386
    else:
        print 386, "error", String(last_error()).split(":")[0]
    end
    try:
        r387 = neg << 2
        print 387, r387
    else:
        print 387, "error", String(last_error()).split(":")[0]
    end
    try:
        r388 = neg << ab
        print 388, r388
    else:
        print 388, "error", String(last_error()).split(":")[0]
    end
    try:
        r389 = neg << lst[1]
        print 389, r389
    else:
        print 389, "error", String(last_error()).split(":")[0]
    end
    try:
        r390 = neg >> it
        print 390, r390
    else:
        print 390, "error", String(last_error()).split(":")[0]
    end
    try:
        r391 = neg >> ai
        print 391, r391
    else:
        print 391, "error", String(last_error()).split(":")[0]
    end
    try:
        r392 = neg >> 2
        print 392, r392
    else:
        print 392, "error", String(last_error()).split(":")[0]
    end
    try:
        r393 = neg >> ab
        print 393, r393
    else:
        print 393, "error", String(last_error()).split(":")[0]
    end
    try:
        r394 = neg >> lst[1]
        print 394, r394
    else:
        print 394, "error", String(last_error()).split(":")[0]
    end
    try:
        r395 = neg ^ it
        print 395, r395
    else:
        print 395, "error", String(last_error()).split(":")[0]
    end
    try:
        r396 = neg ^ ai
        print 396, r396
    else:
        print 396, "error", String(last_error()).split(":")[0]
    end
    try:
        r397 = neg ^ 2
        print 397, r397
    else:
        print 397, "error", String(last_error()).split(":")[0]
    end
    try:
        r398 = neg ^ ab
        print 398, r398
    else:
        print 398, "error", String(last_error()).split(":")[0]
    end
    try:
        r399 = neg ^ lst[1]
        print 399, r399
    else:
        print 399, "error", String(last_error()).split(":")[0]
    end
    try:
        r400 = (it + ai) + it
        print 400, r400
    else:
        print 400, "error", String(last_error()).split(":")[0]
    end
end
function drive4(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r401 = (it + ai) + ai
        print 401, r401
    else:
        print 401, "error", String(last_error()).split(":")[0]
    end
    try:
        r402 = (it + ai) + 2
        print 402, r402
    else:
        print 402, "error", String(last_error()).split(":")[0]
    end
    try:
        r403 = (it + ai) + neg
        print 403, r403
    else:
        print 403, "error", String(last_error()).split(":")[0]
    end
    try:
        r404 = (it + ai) + ab
        print 404, r404
    else:
        print 404, "error", String(last_error()).split(":")[0]
    end
    try:
        r405 = (it + ai) + lst[1]
        print 405, r405
    else:
        print 405, "error", String(last_error()).split(":")[0]
    end
    try:
        r406 = (it + ai) - it
        print 406, r406
    else:
        print 406, "error", String(last_error()).split(":")[0]
    end
    try:
        r407 = (it + ai) - ai
        print 407, r407
    else:
        print 407, "error", String(last_error()).split(":")[0]
    end
    try:
        r408 = (it + ai) - 2
        print 408, r408
    else:
        print 408, "error", String(last_error()).split(":")[0]
    end
    try:
        r409 = (it + ai) - neg
        print 409, r409
    else:
        print 409, "error", String(last_error()).split(":")[0]
    end
    try:
        r410 = (it + ai) - ab
        print 410, r410
    else:
        print 410, "error", String(last_error()).split(":")[0]
    end
    try:
        r411 = (it + ai) - lst[1]
        print 411, r411
    else:
        print 411, "error", String(last_error()).split(":")[0]
    end
    try:
        r412 = (it + ai) * it
        print 412, r412
    else:
        print 412, "error", String(last_error()).split(":")[0]
    end
    try:
        r413 = (it + ai) * ai
        print 413, r413
    else:
        print 413, "error", String(last_error()).split(":")[0]
    end
    try:
        r414 = (it + ai) * 2
        print 414, r414
    else:
        print 414, "error", String(last_error()).split(":")[0]
    end
    try:
        r415 = (it + ai) * neg
        print 415, r415
    else:
        print 415, "error", String(last_error()).split(":")[0]
    end
    try:
        r416 = (it + ai) * ab
        print 416, r416
    else:
        print 416, "error", String(last_error()).split(":")[0]
    end
    try:
        r417 = (it + ai) * lst[1]
        print 417, r417
    else:
        print 417, "error", String(last_error()).split(":")[0]
    end
    try:
        r418 = (it + ai) // it
        print 418, r418
    else:
        print 418, "error", String(last_error()).split(":")[0]
    end
    try:
        r419 = (it + ai) // ai
        print 419, r419
    else:
        print 419, "error", String(last_error()).split(":")[0]
    end
    try:
        r420 = (it + ai) // 2
        print 420, r420
    else:
        print 420, "error", String(last_error()).split(":")[0]
    end
    try:
        r421 = (it + ai) // neg
        print 421, r421
    else:
        print 421, "error", String(last_error()).split(":")[0]
    end
    try:
        r422 = (it + ai) // ab
        print 422, r422
    else:
        print 422, "error", String(last_error()).split(":")[0]
    end
    try:
        r423 = (it + ai) // lst[1]
        print 423, r423
    else:
        print 423, "error", String(last_error()).split(":")[0]
    end
    try:
        r424 = (it + ai) % it
        print 424, r424
    else:
        print 424, "error", String(last_error()).split(":")[0]
    end
    try:
        r425 = (it + ai) % ai
        print 425, r425
    else:
        print 425, "error", String(last_error()).split(":")[0]
    end
    try:
        r426 = (it + ai) % 2
        print 426, r426
    else:
        print 426, "error", String(last_error()).split(":")[0]
    end
    try:
        r427 = (it + ai) % neg
        print 427, r427
    else:
        print 427, "error", String(last_error()).split(":")[0]
    end
    try:
        r428 = (it + ai) % ab
        print 428, r428
    else:
        print 428, "error", String(last_error()).split(":")[0]
    end
    try:
        r429 = (it + ai) % lst[1]
        print 429, r429
    else:
        print 429, "error", String(last_error()).split(":")[0]
    end
    try:
        r430 = (it + ai) & it
        print 430, r430
    else:
        print 430, "error", String(last_error()).split(":")[0]
    end
    try:
        r431 = (it + ai) & ai
        print 431, r431
    else:
        print 431, "error", String(last_error()).split(":")[0]
    end
    try:
        r432 = (it + ai) & 2
        print 432, r432
    else:
        print 432, "error", String(last_error()).split(":")[0]
    end
    try:
        r433 = (it + ai) & neg
        print 433, r433
    else:
        print 433, "error", String(last_error()).split(":")[0]
    end
    try:
        r434 = (it + ai) & ab
        print 434, r434
    else:
        print 434, "error", String(last_error()).split(":")[0]
    end
    try:
        r435 = (it + ai) & lst[1]
        print 435, r435
    else:
        print 435, "error", String(last_error()).split(":")[0]
    end
    try:
        r436 = (it + ai) | it
        print 436, r436
    else:
        print 436, "error", String(last_error()).split(":")[0]
    end
    try:
        r437 = (it + ai) | ai
        print 437, r437
    else:
        print 437, "error", String(last_error()).split(":")[0]
    end
    try:
        r438 = (it + ai) | 2
        print 438, r438
    else:
        print 438, "error", String(last_error()).split(":")[0]
    end
    try:
        r439 = (it + ai) | neg
        print 439, r439
    else:
        print 439, "error", String(last_error()).split(":")[0]
    end
    try:
        r440 = (it + ai) | ab
        print 440, r440
    else:
        print 440, "error", String(last_error()).split(":")[0]
    end
    try:
        r441 = (it + ai) | lst[1]
        print 441, r441
    else:
        print 441, "error", String(last_error()).split(":")[0]
    end
    try:
        r442 = (it + ai) << it
        print 442, r442
    else:
        print 442, "error", String(last_error()).split(":")[0]
    end
    try:
        r443 = (it + ai) << ai
        print 443, r443
    else:
        print 443, "error", String(last_error()).split(":")[0]
    end
    try:
        r444 = (it + ai) << 2
        print 444, r444
    else:
        print 444, "error", String(last_error()).split(":")[0]
    end
    try:
        r445 = (it + ai) << ab
        print 445, r445
    else:
        print 445, "error", String(last_error()).split(":")[0]
    end
    try:
        r446 = (it + ai) << lst[1]
        print 446, r446
    else:
        print 446, "error", String(last_error()).split(":")[0]
    end
    try:
        r447 = (it + ai) >> it
        print 447, r447
    else:
        print 447, "error", String(last_error()).split(":")[0]
    end
    try:
        r448 = (it + ai) >> ai
        print 448, r448
    else:
        print 448, "error", String(last_error()).split(":")[0]
    end
    try:
        r449 = (it + ai) >> 2
        print 449, r449
    else:
        print 449, "error", String(last_error()).split(":")[0]
    end
    try:
        r450 = (it + ai) >> ab
        print 450, r450
    else:
        print 450, "error", String(last_error()).split(":")[0]
    end
    try:
        r451 = (it + ai) >> lst[1]
        print 451, r451
    else:
        print 451, "error", String(last_error()).split(":")[0]
    end
    try:
        r452 = (it + ai) ^ it
        print 452, r452
    else:
        print 452, "error", String(last_error()).split(":")[0]
    end
    try:
        r453 = (it + ai) ^ ai
        print 453, r453
    else:
        print 453, "error", String(last_error()).split(":")[0]
    end
    try:
        r454 = (it + ai) ^ 2
        print 454, r454
    else:
        print 454, "error", String(last_error()).split(":")[0]
    end
    try:
        r455 = (it + ai) ^ ab
        print 455, r455
    else:
        print 455, "error", String(last_error()).split(":")[0]
    end
    try:
        r456 = (it + ai) ^ lst[1]
        print 456, r456
    else:
        print 456, "error", String(last_error()).split(":")[0]
    end
    try:
        r457 = len(lst) + it
        print 457, r457
    else:
        print 457, "error", String(last_error()).split(":")[0]
    end
    try:
        r458 = len(lst) + ai
        print 458, r458
    else:
        print 458, "error", String(last_error()).split(":")[0]
    end
    try:
        r459 = len(lst) + 2
        print 459, r459
    else:
        print 459, "error", String(last_error()).split(":")[0]
    end
    try:
        r460 = len(lst) + neg
        print 460, r460
    else:
        print 460, "error", String(last_error()).split(":")[0]
    end
    try:
        r461 = len(lst) + ab
        print 461, r461
    else:
        print 461, "error", String(last_error()).split(":")[0]
    end
    try:
        r462 = len(lst) + lst[1]
        print 462, r462
    else:
        print 462, "error", String(last_error()).split(":")[0]
    end
    try:
        r463 = len(lst) - it
        print 463, r463
    else:
        print 463, "error", String(last_error()).split(":")[0]
    end
    try:
        r464 = len(lst) - ai
        print 464, r464
    else:
        print 464, "error", String(last_error()).split(":")[0]
    end
    try:
        r465 = len(lst) - 2
        print 465, r465
    else:
        print 465, "error", String(last_error()).split(":")[0]
    end
    try:
        r466 = len(lst) - neg
        print 466, r466
    else:
        print 466, "error", String(last_error()).split(":")[0]
    end
    try:
        r467 = len(lst) - ab
        print 467, r467
    else:
        print 467, "error", String(last_error()).split(":")[0]
    end
    try:
        r468 = len(lst) - lst[1]
        print 468, r468
    else:
        print 468, "error", String(last_error()).split(":")[0]
    end
    try:
        r469 = len(lst) * it
        print 469, r469
    else:
        print 469, "error", String(last_error()).split(":")[0]
    end
    try:
        r470 = len(lst) * ai
        print 470, r470
    else:
        print 470, "error", String(last_error()).split(":")[0]
    end
    try:
        r471 = len(lst) * 2
        print 471, r471
    else:
        print 471, "error", String(last_error()).split(":")[0]
    end
    try:
        r472 = len(lst) * neg
        print 472, r472
    else:
        print 472, "error", String(last_error()).split(":")[0]
    end
    try:
        r473 = len(lst) * ab
        print 473, r473
    else:
        print 473, "error", String(last_error()).split(":")[0]
    end
    try:
        r474 = len(lst) * lst[1]
        print 474, r474
    else:
        print 474, "error", String(last_error()).split(":")[0]
    end
    try:
        r475 = len(lst) // it
        print 475, r475
    else:
        print 475, "error", String(last_error()).split(":")[0]
    end
    try:
        r476 = len(lst) // ai
        print 476, r476
    else:
        print 476, "error", String(last_error()).split(":")[0]
    end
    try:
        r477 = len(lst) // 2
        print 477, r477
    else:
        print 477, "error", String(last_error()).split(":")[0]
    end
    try:
        r478 = len(lst) // neg
        print 478, r478
    else:
        print 478, "error", String(last_error()).split(":")[0]
    end
    try:
        r479 = len(lst) // ab
        print 479, r479
    else:
        print 479, "error", String(last_error()).split(":")[0]
    end
    try:
        r480 = len(lst) // lst[1]
        print 480, r480
    else:
        print 480, "error", String(last_error()).split(":")[0]
    end
    try:
        r481 = len(lst) % it
        print 481, r481
    else:
        print 481, "error", String(last_error()).split(":")[0]
    end
    try:
        r482 = len(lst) % ai
        print 482, r482
    else:
        print 482, "error", String(last_error()).split(":")[0]
    end
    try:
        r483 = len(lst) % 2
        print 483, r483
    else:
        print 483, "error", String(last_error()).split(":")[0]
    end
    try:
        r484 = len(lst) % neg
        print 484, r484
    else:
        print 484, "error", String(last_error()).split(":")[0]
    end
    try:
        r485 = len(lst) % ab
        print 485, r485
    else:
        print 485, "error", String(last_error()).split(":")[0]
    end
    try:
        r486 = len(lst) % lst[1]
        print 486, r486
    else:
        print 486, "error", String(last_error()).split(":")[0]
    end
    try:
        r487 = len(lst) & it
        print 487, r487
    else:
        print 487, "error", String(last_error()).split(":")[0]
    end
    try:
        r488 = len(lst) & ai
        print 488, r488
    else:
        print 488, "error", String(last_error()).split(":")[0]
    end
    try:
        r489 = len(lst) & 2
        print 489, r489
    else:
        print 489, "error", String(last_error()).split(":")[0]
    end
    try:
        r490 = len(lst) & neg
        print 490, r490
    else:
        print 490, "error", String(last_error()).split(":")[0]
    end
    try:
        r491 = len(lst) & ab
        print 491, r491
    else:
        print 491, "error", String(last_error()).split(":")[0]
    end
    try:
        r492 = len(lst) & lst[1]
        print 492, r492
    else:
        print 492, "error", String(last_error()).split(":")[0]
    end
    try:
        r493 = len(lst) | it
        print 493, r493
    else:
        print 493, "error", String(last_error()).split(":")[0]
    end
    try:
        r494 = len(lst) | ai
        print 494, r494
    else:
        print 494, "error", String(last_error()).split(":")[0]
    end
    try:
        r495 = len(lst) | 2
        print 495, r495
    else:
        print 495, "error", String(last_error()).split(":")[0]
    end
    try:
        r496 = len(lst) | neg
        print 496, r496
    else:
        print 496, "error", String(last_error()).split(":")[0]
    end
    try:
        r497 = len(lst) | ab
        print 497, r497
    else:
        print 497, "error", String(last_error()).split(":")[0]
    end
    try:
        r498 = len(lst) | lst[1]
        print 498, r498
    else:
        print 498, "error", String(last_error()).split(":")[0]
    end
    try:
        r499 = len(lst) << it
        print 499, r499
    else:
        print 499, "error", String(last_error()).split(":")[0]
    end
    try:
        r500 = len(lst) << ai
        print 500, r500
    else:
        print 500, "error", String(last_error()).split(":")[0]
    end
end
function drive5(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r501 = len(lst) << 2
        print 501, r501
    else:
        print 501, "error", String(last_error()).split(":")[0]
    end
    try:
        r502 = len(lst) << ab
        print 502, r502
    else:
        print 502, "error", String(last_error()).split(":")[0]
    end
    try:
        r503 = len(lst) << lst[1]
        print 503, r503
    else:
        print 503, "error", String(last_error()).split(":")[0]
    end
    try:
        r504 = len(lst) >> it
        print 504, r504
    else:
        print 504, "error", String(last_error()).split(":")[0]
    end
    try:
        r505 = len(lst) >> ai
        print 505, r505
    else:
        print 505, "error", String(last_error()).split(":")[0]
    end
    try:
        r506 = len(lst) >> 2
        print 506, r506
    else:
        print 506, "error", String(last_error()).split(":")[0]
    end
    try:
        r507 = len(lst) >> ab
        print 507, r507
    else:
        print 507, "error", String(last_error()).split(":")[0]
    end
    try:
        r508 = len(lst) >> lst[1]
        print 508, r508
    else:
        print 508, "error", String(last_error()).split(":")[0]
    end
    try:
        r509 = len(lst) ^ it
        print 509, r509
    else:
        print 509, "error", String(last_error()).split(":")[0]
    end
    try:
        r510 = len(lst) ^ ai
        print 510, r510
    else:
        print 510, "error", String(last_error()).split(":")[0]
    end
    try:
        r511 = len(lst) ^ 2
        print 511, r511
    else:
        print 511, "error", String(last_error()).split(":")[0]
    end
    try:
        r512 = len(lst) ^ ab
        print 512, r512
    else:
        print 512, "error", String(last_error()).split(":")[0]
    end
    try:
        r513 = len(lst) ^ lst[1]
        print 513, r513
    else:
        print 513, "error", String(last_error()).split(":")[0]
    end
    try:
        r514 = d["n"] + it
        print 514, r514
    else:
        print 514, "error", String(last_error()).split(":")[0]
    end
    try:
        r515 = d["n"] + ai
        print 515, r515
    else:
        print 515, "error", String(last_error()).split(":")[0]
    end
    try:
        r516 = d["n"] + 2
        print 516, r516
    else:
        print 516, "error", String(last_error()).split(":")[0]
    end
    try:
        r517 = d["n"] + neg
        print 517, r517
    else:
        print 517, "error", String(last_error()).split(":")[0]
    end
    try:
        r518 = d["n"] + ab
        print 518, r518
    else:
        print 518, "error", String(last_error()).split(":")[0]
    end
    try:
        r519 = d["n"] + lst[1]
        print 519, r519
    else:
        print 519, "error", String(last_error()).split(":")[0]
    end
    try:
        r520 = d["n"] - it
        print 520, r520
    else:
        print 520, "error", String(last_error()).split(":")[0]
    end
    try:
        r521 = d["n"] - ai
        print 521, r521
    else:
        print 521, "error", String(last_error()).split(":")[0]
    end
    try:
        r522 = d["n"] - 2
        print 522, r522
    else:
        print 522, "error", String(last_error()).split(":")[0]
    end
    try:
        r523 = d["n"] - neg
        print 523, r523
    else:
        print 523, "error", String(last_error()).split(":")[0]
    end
    try:
        r524 = d["n"] - ab
        print 524, r524
    else:
        print 524, "error", String(last_error()).split(":")[0]
    end
    try:
        r525 = d["n"] - lst[1]
        print 525, r525
    else:
        print 525, "error", String(last_error()).split(":")[0]
    end
    try:
        r526 = d["n"] * it
        print 526, r526
    else:
        print 526, "error", String(last_error()).split(":")[0]
    end
    try:
        r527 = d["n"] * ai
        print 527, r527
    else:
        print 527, "error", String(last_error()).split(":")[0]
    end
    try:
        r528 = d["n"] * 2
        print 528, r528
    else:
        print 528, "error", String(last_error()).split(":")[0]
    end
    try:
        r529 = d["n"] * neg
        print 529, r529
    else:
        print 529, "error", String(last_error()).split(":")[0]
    end
    try:
        r530 = d["n"] * ab
        print 530, r530
    else:
        print 530, "error", String(last_error()).split(":")[0]
    end
    try:
        r531 = d["n"] * lst[1]
        print 531, r531
    else:
        print 531, "error", String(last_error()).split(":")[0]
    end
    try:
        r532 = d["n"] // it
        print 532, r532
    else:
        print 532, "error", String(last_error()).split(":")[0]
    end
    try:
        r533 = d["n"] // ai
        print 533, r533
    else:
        print 533, "error", String(last_error()).split(":")[0]
    end
    try:
        r534 = d["n"] // 2
        print 534, r534
    else:
        print 534, "error", String(last_error()).split(":")[0]
    end
    try:
        r535 = d["n"] // neg
        print 535, r535
    else:
        print 535, "error", String(last_error()).split(":")[0]
    end
    try:
        r536 = d["n"] // ab
        print 536, r536
    else:
        print 536, "error", String(last_error()).split(":")[0]
    end
    try:
        r537 = d["n"] // lst[1]
        print 537, r537
    else:
        print 537, "error", String(last_error()).split(":")[0]
    end
    try:
        r538 = d["n"] % it
        print 538, r538
    else:
        print 538, "error", String(last_error()).split(":")[0]
    end
    try:
        r539 = d["n"] % ai
        print 539, r539
    else:
        print 539, "error", String(last_error()).split(":")[0]
    end
    try:
        r540 = d["n"] % 2
        print 540, r540
    else:
        print 540, "error", String(last_error()).split(":")[0]
    end
    try:
        r541 = d["n"] % neg
        print 541, r541
    else:
        print 541, "error", String(last_error()).split(":")[0]
    end
    try:
        r542 = d["n"] % ab
        print 542, r542
    else:
        print 542, "error", String(last_error()).split(":")[0]
    end
    try:
        r543 = d["n"] % lst[1]
        print 543, r543
    else:
        print 543, "error", String(last_error()).split(":")[0]
    end
    try:
        r544 = d["n"] & it
        print 544, r544
    else:
        print 544, "error", String(last_error()).split(":")[0]
    end
    try:
        r545 = d["n"] & ai
        print 545, r545
    else:
        print 545, "error", String(last_error()).split(":")[0]
    end
    try:
        r546 = d["n"] & 2
        print 546, r546
    else:
        print 546, "error", String(last_error()).split(":")[0]
    end
    try:
        r547 = d["n"] & neg
        print 547, r547
    else:
        print 547, "error", String(last_error()).split(":")[0]
    end
    try:
        r548 = d["n"] & ab
        print 548, r548
    else:
        print 548, "error", String(last_error()).split(":")[0]
    end
    try:
        r549 = d["n"] & lst[1]
        print 549, r549
    else:
        print 549, "error", String(last_error()).split(":")[0]
    end
    try:
        r550 = d["n"] | it
        print 550, r550
    else:
        print 550, "error", String(last_error()).split(":")[0]
    end
    try:
        r551 = d["n"] | ai
        print 551, r551
    else:
        print 551, "error", String(last_error()).split(":")[0]
    end
    try:
        r552 = d["n"] | 2
        print 552, r552
    else:
        print 552, "error", String(last_error()).split(":")[0]
    end
    try:
        r553 = d["n"] | neg
        print 553, r553
    else:
        print 553, "error", String(last_error()).split(":")[0]
    end
    try:
        r554 = d["n"] | ab
        print 554, r554
    else:
        print 554, "error", String(last_error()).split(":")[0]
    end
    try:
        r555 = d["n"] | lst[1]
        print 555, r555
    else:
        print 555, "error", String(last_error()).split(":")[0]
    end
    try:
        r556 = d["n"] << it
        print 556, r556
    else:
        print 556, "error", String(last_error()).split(":")[0]
    end
    try:
        r557 = d["n"] << ai
        print 557, r557
    else:
        print 557, "error", String(last_error()).split(":")[0]
    end
    try:
        r558 = d["n"] << 2
        print 558, r558
    else:
        print 558, "error", String(last_error()).split(":")[0]
    end
    try:
        r559 = d["n"] << ab
        print 559, r559
    else:
        print 559, "error", String(last_error()).split(":")[0]
    end
    try:
        r560 = d["n"] << lst[1]
        print 560, r560
    else:
        print 560, "error", String(last_error()).split(":")[0]
    end
    try:
        r561 = d["n"] >> it
        print 561, r561
    else:
        print 561, "error", String(last_error()).split(":")[0]
    end
    try:
        r562 = d["n"] >> ai
        print 562, r562
    else:
        print 562, "error", String(last_error()).split(":")[0]
    end
    try:
        r563 = d["n"] >> 2
        print 563, r563
    else:
        print 563, "error", String(last_error()).split(":")[0]
    end
    try:
        r564 = d["n"] >> ab
        print 564, r564
    else:
        print 564, "error", String(last_error()).split(":")[0]
    end
    try:
        r565 = d["n"] >> lst[1]
        print 565, r565
    else:
        print 565, "error", String(last_error()).split(":")[0]
    end
    try:
        r566 = d["n"] ^ it
        print 566, r566
    else:
        print 566, "error", String(last_error()).split(":")[0]
    end
    try:
        r567 = d["n"] ^ ai
        print 567, r567
    else:
        print 567, "error", String(last_error()).split(":")[0]
    end
    try:
        r568 = d["n"] ^ 2
        print 568, r568
    else:
        print 568, "error", String(last_error()).split(":")[0]
    end
    try:
        r569 = d["n"] ^ ab
        print 569, r569
    else:
        print 569, "error", String(last_error()).split(":")[0]
    end
    try:
        r570 = d["n"] ^ lst[1]
        print 570, r570
    else:
        print 570, "error", String(last_error()).split(":")[0]
    end
    try:
        r571 = lst[1] + it
        print 571, r571
    else:
        print 571, "error", String(last_error()).split(":")[0]
    end
    try:
        r572 = lst[1] + ai
        print 572, r572
    else:
        print 572, "error", String(last_error()).split(":")[0]
    end
    try:
        r573 = lst[1] + 2
        print 573, r573
    else:
        print 573, "error", String(last_error()).split(":")[0]
    end
    try:
        r574 = lst[1] + neg
        print 574, r574
    else:
        print 574, "error", String(last_error()).split(":")[0]
    end
    try:
        r575 = lst[1] + ab
        print 575, r575
    else:
        print 575, "error", String(last_error()).split(":")[0]
    end
    try:
        r576 = lst[1] + lst[1]
        print 576, r576
    else:
        print 576, "error", String(last_error()).split(":")[0]
    end
    try:
        r577 = lst[1] - it
        print 577, r577
    else:
        print 577, "error", String(last_error()).split(":")[0]
    end
    try:
        r578 = lst[1] - ai
        print 578, r578
    else:
        print 578, "error", String(last_error()).split(":")[0]
    end
    try:
        r579 = lst[1] - 2
        print 579, r579
    else:
        print 579, "error", String(last_error()).split(":")[0]
    end
    try:
        r580 = lst[1] - neg
        print 580, r580
    else:
        print 580, "error", String(last_error()).split(":")[0]
    end
    try:
        r581 = lst[1] - ab
        print 581, r581
    else:
        print 581, "error", String(last_error()).split(":")[0]
    end
    try:
        r582 = lst[1] - lst[1]
        print 582, r582
    else:
        print 582, "error", String(last_error()).split(":")[0]
    end
    try:
        r583 = lst[1] * it
        print 583, r583
    else:
        print 583, "error", String(last_error()).split(":")[0]
    end
    try:
        r584 = lst[1] * ai
        print 584, r584
    else:
        print 584, "error", String(last_error()).split(":")[0]
    end
    try:
        r585 = lst[1] * 2
        print 585, r585
    else:
        print 585, "error", String(last_error()).split(":")[0]
    end
    try:
        r586 = lst[1] * neg
        print 586, r586
    else:
        print 586, "error", String(last_error()).split(":")[0]
    end
    try:
        r587 = lst[1] * ab
        print 587, r587
    else:
        print 587, "error", String(last_error()).split(":")[0]
    end
    try:
        r588 = lst[1] * lst[1]
        print 588, r588
    else:
        print 588, "error", String(last_error()).split(":")[0]
    end
    try:
        r589 = lst[1] // it
        print 589, r589
    else:
        print 589, "error", String(last_error()).split(":")[0]
    end
    try:
        r590 = lst[1] // ai
        print 590, r590
    else:
        print 590, "error", String(last_error()).split(":")[0]
    end
    try:
        r591 = lst[1] // 2
        print 591, r591
    else:
        print 591, "error", String(last_error()).split(":")[0]
    end
    try:
        r592 = lst[1] // neg
        print 592, r592
    else:
        print 592, "error", String(last_error()).split(":")[0]
    end
    try:
        r593 = lst[1] // ab
        print 593, r593
    else:
        print 593, "error", String(last_error()).split(":")[0]
    end
    try:
        r594 = lst[1] // lst[1]
        print 594, r594
    else:
        print 594, "error", String(last_error()).split(":")[0]
    end
    try:
        r595 = lst[1] % it
        print 595, r595
    else:
        print 595, "error", String(last_error()).split(":")[0]
    end
    try:
        r596 = lst[1] % ai
        print 596, r596
    else:
        print 596, "error", String(last_error()).split(":")[0]
    end
    try:
        r597 = lst[1] % 2
        print 597, r597
    else:
        print 597, "error", String(last_error()).split(":")[0]
    end
    try:
        r598 = lst[1] % neg
        print 598, r598
    else:
        print 598, "error", String(last_error()).split(":")[0]
    end
    try:
        r599 = lst[1] % ab
        print 599, r599
    else:
        print 599, "error", String(last_error()).split(":")[0]
    end
    try:
        r600 = lst[1] % lst[1]
        print 600, r600
    else:
        print 600, "error", String(last_error()).split(":")[0]
    end
end
function drive6(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r601 = lst[1] & it
        print 601, r601
    else:
        print 601, "error", String(last_error()).split(":")[0]
    end
    try:
        r602 = lst[1] & ai
        print 602, r602
    else:
        print 602, "error", String(last_error()).split(":")[0]
    end
    try:
        r603 = lst[1] & 2
        print 603, r603
    else:
        print 603, "error", String(last_error()).split(":")[0]
    end
    try:
        r604 = lst[1] & neg
        print 604, r604
    else:
        print 604, "error", String(last_error()).split(":")[0]
    end
    try:
        r605 = lst[1] & ab
        print 605, r605
    else:
        print 605, "error", String(last_error()).split(":")[0]
    end
    try:
        r606 = lst[1] & lst[1]
        print 606, r606
    else:
        print 606, "error", String(last_error()).split(":")[0]
    end
    try:
        r607 = lst[1] | it
        print 607, r607
    else:
        print 607, "error", String(last_error()).split(":")[0]
    end
    try:
        r608 = lst[1] | ai
        print 608, r608
    else:
        print 608, "error", String(last_error()).split(":")[0]
    end
    try:
        r609 = lst[1] | 2
        print 609, r609
    else:
        print 609, "error", String(last_error()).split(":")[0]
    end
    try:
        r610 = lst[1] | neg
        print 610, r610
    else:
        print 610, "error", String(last_error()).split(":")[0]
    end
    try:
        r611 = lst[1] | ab
        print 611, r611
    else:
        print 611, "error", String(last_error()).split(":")[0]
    end
    try:
        r612 = lst[1] | lst[1]
        print 612, r612
    else:
        print 612, "error", String(last_error()).split(":")[0]
    end
    try:
        r613 = lst[1] << it
        print 613, r613
    else:
        print 613, "error", String(last_error()).split(":")[0]
    end
    try:
        r614 = lst[1] << ai
        print 614, r614
    else:
        print 614, "error", String(last_error()).split(":")[0]
    end
    try:
        r615 = lst[1] << 2
        print 615, r615
    else:
        print 615, "error", String(last_error()).split(":")[0]
    end
    try:
        r616 = lst[1] << ab
        print 616, r616
    else:
        print 616, "error", String(last_error()).split(":")[0]
    end
    try:
        r617 = lst[1] << lst[1]
        print 617, r617
    else:
        print 617, "error", String(last_error()).split(":")[0]
    end
    try:
        r618 = lst[1] >> it
        print 618, r618
    else:
        print 618, "error", String(last_error()).split(":")[0]
    end
    try:
        r619 = lst[1] >> ai
        print 619, r619
    else:
        print 619, "error", String(last_error()).split(":")[0]
    end
    try:
        r620 = lst[1] >> 2
        print 620, r620
    else:
        print 620, "error", String(last_error()).split(":")[0]
    end
    try:
        r621 = lst[1] >> ab
        print 621, r621
    else:
        print 621, "error", String(last_error()).split(":")[0]
    end
    try:
        r622 = lst[1] >> lst[1]
        print 622, r622
    else:
        print 622, "error", String(last_error()).split(":")[0]
    end
    try:
        r623 = lst[1] ^ it
        print 623, r623
    else:
        print 623, "error", String(last_error()).split(":")[0]
    end
    try:
        r624 = lst[1] ^ ai
        print 624, r624
    else:
        print 624, "error", String(last_error()).split(":")[0]
    end
    try:
        r625 = lst[1] ^ 2
        print 625, r625
    else:
        print 625, "error", String(last_error()).split(":")[0]
    end
    try:
        r626 = lst[1] ^ ab
        print 626, r626
    else:
        print 626, "error", String(last_error()).split(":")[0]
    end
    try:
        r627 = lst[1] ^ lst[1]
        print 627, r627
    else:
        print 627, "error", String(last_error()).split(":")[0]
    end
    try:
        r628 = obj.n + it
        print 628, r628
    else:
        print 628, "error", String(last_error()).split(":")[0]
    end
    try:
        r629 = obj.n + ai
        print 629, r629
    else:
        print 629, "error", String(last_error()).split(":")[0]
    end
    try:
        r630 = obj.n + 2
        print 630, r630
    else:
        print 630, "error", String(last_error()).split(":")[0]
    end
    try:
        r631 = obj.n + neg
        print 631, r631
    else:
        print 631, "error", String(last_error()).split(":")[0]
    end
    try:
        r632 = obj.n + ab
        print 632, r632
    else:
        print 632, "error", String(last_error()).split(":")[0]
    end
    try:
        r633 = obj.n + lst[1]
        print 633, r633
    else:
        print 633, "error", String(last_error()).split(":")[0]
    end
    try:
        r634 = obj.n - it
        print 634, r634
    else:
        print 634, "error", String(last_error()).split(":")[0]
    end
    try:
        r635 = obj.n - ai
        print 635, r635
    else:
        print 635, "error", String(last_error()).split(":")[0]
    end
    try:
        r636 = obj.n - 2
        print 636, r636
    else:
        print 636, "error", String(last_error()).split(":")[0]
    end
    try:
        r637 = obj.n - neg
        print 637, r637
    else:
        print 637, "error", String(last_error()).split(":")[0]
    end
    try:
        r638 = obj.n - ab
        print 638, r638
    else:
        print 638, "error", String(last_error()).split(":")[0]
    end
    try:
        r639 = obj.n - lst[1]
        print 639, r639
    else:
        print 639, "error", String(last_error()).split(":")[0]
    end
    try:
        r640 = obj.n * it
        print 640, r640
    else:
        print 640, "error", String(last_error()).split(":")[0]
    end
    try:
        r641 = obj.n * ai
        print 641, r641
    else:
        print 641, "error", String(last_error()).split(":")[0]
    end
    try:
        r642 = obj.n * 2
        print 642, r642
    else:
        print 642, "error", String(last_error()).split(":")[0]
    end
    try:
        r643 = obj.n * neg
        print 643, r643
    else:
        print 643, "error", String(last_error()).split(":")[0]
    end
    try:
        r644 = obj.n * ab
        print 644, r644
    else:
        print 644, "error", String(last_error()).split(":")[0]
    end
    try:
        r645 = obj.n * lst[1]
        print 645, r645
    else:
        print 645, "error", String(last_error()).split(":")[0]
    end
    try:
        r646 = obj.n // it
        print 646, r646
    else:
        print 646, "error", String(last_error()).split(":")[0]
    end
    try:
        r647 = obj.n // ai
        print 647, r647
    else:
        print 647, "error", String(last_error()).split(":")[0]
    end
    try:
        r648 = obj.n // 2
        print 648, r648
    else:
        print 648, "error", String(last_error()).split(":")[0]
    end
    try:
        r649 = obj.n // neg
        print 649, r649
    else:
        print 649, "error", String(last_error()).split(":")[0]
    end
    try:
        r650 = obj.n // ab
        print 650, r650
    else:
        print 650, "error", String(last_error()).split(":")[0]
    end
    try:
        r651 = obj.n // lst[1]
        print 651, r651
    else:
        print 651, "error", String(last_error()).split(":")[0]
    end
    try:
        r652 = obj.n % it
        print 652, r652
    else:
        print 652, "error", String(last_error()).split(":")[0]
    end
    try:
        r653 = obj.n % ai
        print 653, r653
    else:
        print 653, "error", String(last_error()).split(":")[0]
    end
    try:
        r654 = obj.n % 2
        print 654, r654
    else:
        print 654, "error", String(last_error()).split(":")[0]
    end
    try:
        r655 = obj.n % neg
        print 655, r655
    else:
        print 655, "error", String(last_error()).split(":")[0]
    end
    try:
        r656 = obj.n % ab
        print 656, r656
    else:
        print 656, "error", String(last_error()).split(":")[0]
    end
    try:
        r657 = obj.n % lst[1]
        print 657, r657
    else:
        print 657, "error", String(last_error()).split(":")[0]
    end
    try:
        r658 = obj.n & it
        print 658, r658
    else:
        print 658, "error", String(last_error()).split(":")[0]
    end
    try:
        r659 = obj.n & ai
        print 659, r659
    else:
        print 659, "error", String(last_error()).split(":")[0]
    end
    try:
        r660 = obj.n & 2
        print 660, r660
    else:
        print 660, "error", String(last_error()).split(":")[0]
    end
    try:
        r661 = obj.n & neg
        print 661, r661
    else:
        print 661, "error", String(last_error()).split(":")[0]
    end
    try:
        r662 = obj.n & ab
        print 662, r662
    else:
        print 662, "error", String(last_error()).split(":")[0]
    end
    try:
        r663 = obj.n & lst[1]
        print 663, r663
    else:
        print 663, "error", String(last_error()).split(":")[0]
    end
    try:
        r664 = obj.n | it
        print 664, r664
    else:
        print 664, "error", String(last_error()).split(":")[0]
    end
    try:
        r665 = obj.n | ai
        print 665, r665
    else:
        print 665, "error", String(last_error()).split(":")[0]
    end
    try:
        r666 = obj.n | 2
        print 666, r666
    else:
        print 666, "error", String(last_error()).split(":")[0]
    end
    try:
        r667 = obj.n | neg
        print 667, r667
    else:
        print 667, "error", String(last_error()).split(":")[0]
    end
    try:
        r668 = obj.n | ab
        print 668, r668
    else:
        print 668, "error", String(last_error()).split(":")[0]
    end
    try:
        r669 = obj.n | lst[1]
        print 669, r669
    else:
        print 669, "error", String(last_error()).split(":")[0]
    end
    try:
        r670 = obj.n << it
        print 670, r670
    else:
        print 670, "error", String(last_error()).split(":")[0]
    end
    try:
        r671 = obj.n << ai
        print 671, r671
    else:
        print 671, "error", String(last_error()).split(":")[0]
    end
    try:
        r672 = obj.n << 2
        print 672, r672
    else:
        print 672, "error", String(last_error()).split(":")[0]
    end
    try:
        r673 = obj.n << ab
        print 673, r673
    else:
        print 673, "error", String(last_error()).split(":")[0]
    end
    try:
        r674 = obj.n << lst[1]
        print 674, r674
    else:
        print 674, "error", String(last_error()).split(":")[0]
    end
    try:
        r675 = obj.n >> it
        print 675, r675
    else:
        print 675, "error", String(last_error()).split(":")[0]
    end
    try:
        r676 = obj.n >> ai
        print 676, r676
    else:
        print 676, "error", String(last_error()).split(":")[0]
    end
    try:
        r677 = obj.n >> 2
        print 677, r677
    else:
        print 677, "error", String(last_error()).split(":")[0]
    end
    try:
        r678 = obj.n >> ab
        print 678, r678
    else:
        print 678, "error", String(last_error()).split(":")[0]
    end
    try:
        r679 = obj.n >> lst[1]
        print 679, r679
    else:
        print 679, "error", String(last_error()).split(":")[0]
    end
    try:
        r680 = obj.n ^ it
        print 680, r680
    else:
        print 680, "error", String(last_error()).split(":")[0]
    end
    try:
        r681 = obj.n ^ ai
        print 681, r681
    else:
        print 681, "error", String(last_error()).split(":")[0]
    end
    try:
        r682 = obj.n ^ 2
        print 682, r682
    else:
        print 682, "error", String(last_error()).split(":")[0]
    end
    try:
        r683 = obj.n ^ ab
        print 683, r683
    else:
        print 683, "error", String(last_error()).split(":")[0]
    end
    try:
        r684 = obj.n ^ lst[1]
        print 684, r684
    else:
        print 684, "error", String(last_error()).split(":")[0]
    end
    try:
        r685 = pick_i(1) + it
        print 685, r685
    else:
        print 685, "error", String(last_error()).split(":")[0]
    end
    try:
        r686 = pick_i(1) + ai
        print 686, r686
    else:
        print 686, "error", String(last_error()).split(":")[0]
    end
    try:
        r687 = pick_i(1) + 2
        print 687, r687
    else:
        print 687, "error", String(last_error()).split(":")[0]
    end
    try:
        r688 = pick_i(1) + neg
        print 688, r688
    else:
        print 688, "error", String(last_error()).split(":")[0]
    end
    try:
        r689 = pick_i(1) + ab
        print 689, r689
    else:
        print 689, "error", String(last_error()).split(":")[0]
    end
    try:
        r690 = pick_i(1) + lst[1]
        print 690, r690
    else:
        print 690, "error", String(last_error()).split(":")[0]
    end
    try:
        r691 = pick_i(1) - it
        print 691, r691
    else:
        print 691, "error", String(last_error()).split(":")[0]
    end
    try:
        r692 = pick_i(1) - ai
        print 692, r692
    else:
        print 692, "error", String(last_error()).split(":")[0]
    end
    try:
        r693 = pick_i(1) - 2
        print 693, r693
    else:
        print 693, "error", String(last_error()).split(":")[0]
    end
    try:
        r694 = pick_i(1) - neg
        print 694, r694
    else:
        print 694, "error", String(last_error()).split(":")[0]
    end
    try:
        r695 = pick_i(1) - ab
        print 695, r695
    else:
        print 695, "error", String(last_error()).split(":")[0]
    end
    try:
        r696 = pick_i(1) - lst[1]
        print 696, r696
    else:
        print 696, "error", String(last_error()).split(":")[0]
    end
    try:
        r697 = pick_i(1) * it
        print 697, r697
    else:
        print 697, "error", String(last_error()).split(":")[0]
    end
    try:
        r698 = pick_i(1) * ai
        print 698, r698
    else:
        print 698, "error", String(last_error()).split(":")[0]
    end
    try:
        r699 = pick_i(1) * 2
        print 699, r699
    else:
        print 699, "error", String(last_error()).split(":")[0]
    end
    try:
        r700 = pick_i(1) * neg
        print 700, r700
    else:
        print 700, "error", String(last_error()).split(":")[0]
    end
end
function drive7(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r701 = pick_i(1) * ab
        print 701, r701
    else:
        print 701, "error", String(last_error()).split(":")[0]
    end
    try:
        r702 = pick_i(1) * lst[1]
        print 702, r702
    else:
        print 702, "error", String(last_error()).split(":")[0]
    end
    try:
        r703 = pick_i(1) // it
        print 703, r703
    else:
        print 703, "error", String(last_error()).split(":")[0]
    end
    try:
        r704 = pick_i(1) // ai
        print 704, r704
    else:
        print 704, "error", String(last_error()).split(":")[0]
    end
    try:
        r705 = pick_i(1) // 2
        print 705, r705
    else:
        print 705, "error", String(last_error()).split(":")[0]
    end
    try:
        r706 = pick_i(1) // neg
        print 706, r706
    else:
        print 706, "error", String(last_error()).split(":")[0]
    end
    try:
        r707 = pick_i(1) // ab
        print 707, r707
    else:
        print 707, "error", String(last_error()).split(":")[0]
    end
    try:
        r708 = pick_i(1) // lst[1]
        print 708, r708
    else:
        print 708, "error", String(last_error()).split(":")[0]
    end
    try:
        r709 = pick_i(1) % it
        print 709, r709
    else:
        print 709, "error", String(last_error()).split(":")[0]
    end
    try:
        r710 = pick_i(1) % ai
        print 710, r710
    else:
        print 710, "error", String(last_error()).split(":")[0]
    end
    try:
        r711 = pick_i(1) % 2
        print 711, r711
    else:
        print 711, "error", String(last_error()).split(":")[0]
    end
    try:
        r712 = pick_i(1) % neg
        print 712, r712
    else:
        print 712, "error", String(last_error()).split(":")[0]
    end
    try:
        r713 = pick_i(1) % ab
        print 713, r713
    else:
        print 713, "error", String(last_error()).split(":")[0]
    end
    try:
        r714 = pick_i(1) % lst[1]
        print 714, r714
    else:
        print 714, "error", String(last_error()).split(":")[0]
    end
    try:
        r715 = pick_i(1) & it
        print 715, r715
    else:
        print 715, "error", String(last_error()).split(":")[0]
    end
    try:
        r716 = pick_i(1) & ai
        print 716, r716
    else:
        print 716, "error", String(last_error()).split(":")[0]
    end
    try:
        r717 = pick_i(1) & 2
        print 717, r717
    else:
        print 717, "error", String(last_error()).split(":")[0]
    end
    try:
        r718 = pick_i(1) & neg
        print 718, r718
    else:
        print 718, "error", String(last_error()).split(":")[0]
    end
    try:
        r719 = pick_i(1) & ab
        print 719, r719
    else:
        print 719, "error", String(last_error()).split(":")[0]
    end
    try:
        r720 = pick_i(1) & lst[1]
        print 720, r720
    else:
        print 720, "error", String(last_error()).split(":")[0]
    end
    try:
        r721 = pick_i(1) | it
        print 721, r721
    else:
        print 721, "error", String(last_error()).split(":")[0]
    end
    try:
        r722 = pick_i(1) | ai
        print 722, r722
    else:
        print 722, "error", String(last_error()).split(":")[0]
    end
    try:
        r723 = pick_i(1) | 2
        print 723, r723
    else:
        print 723, "error", String(last_error()).split(":")[0]
    end
    try:
        r724 = pick_i(1) | neg
        print 724, r724
    else:
        print 724, "error", String(last_error()).split(":")[0]
    end
    try:
        r725 = pick_i(1) | ab
        print 725, r725
    else:
        print 725, "error", String(last_error()).split(":")[0]
    end
    try:
        r726 = pick_i(1) | lst[1]
        print 726, r726
    else:
        print 726, "error", String(last_error()).split(":")[0]
    end
    try:
        r727 = pick_i(1) << it
        print 727, r727
    else:
        print 727, "error", String(last_error()).split(":")[0]
    end
    try:
        r728 = pick_i(1) << ai
        print 728, r728
    else:
        print 728, "error", String(last_error()).split(":")[0]
    end
    try:
        r729 = pick_i(1) << 2
        print 729, r729
    else:
        print 729, "error", String(last_error()).split(":")[0]
    end
    try:
        r730 = pick_i(1) << ab
        print 730, r730
    else:
        print 730, "error", String(last_error()).split(":")[0]
    end
    try:
        r731 = pick_i(1) << lst[1]
        print 731, r731
    else:
        print 731, "error", String(last_error()).split(":")[0]
    end
    try:
        r732 = pick_i(1) >> it
        print 732, r732
    else:
        print 732, "error", String(last_error()).split(":")[0]
    end
    try:
        r733 = pick_i(1) >> ai
        print 733, r733
    else:
        print 733, "error", String(last_error()).split(":")[0]
    end
    try:
        r734 = pick_i(1) >> 2
        print 734, r734
    else:
        print 734, "error", String(last_error()).split(":")[0]
    end
    try:
        r735 = pick_i(1) >> ab
        print 735, r735
    else:
        print 735, "error", String(last_error()).split(":")[0]
    end
    try:
        r736 = pick_i(1) >> lst[1]
        print 736, r736
    else:
        print 736, "error", String(last_error()).split(":")[0]
    end
    try:
        r737 = pick_i(1) ^ it
        print 737, r737
    else:
        print 737, "error", String(last_error()).split(":")[0]
    end
    try:
        r738 = pick_i(1) ^ ai
        print 738, r738
    else:
        print 738, "error", String(last_error()).split(":")[0]
    end
    try:
        r739 = pick_i(1) ^ 2
        print 739, r739
    else:
        print 739, "error", String(last_error()).split(":")[0]
    end
    try:
        r740 = pick_i(1) ^ ab
        print 740, r740
    else:
        print 740, "error", String(last_error()).split(":")[0]
    end
    try:
        r741 = pick_i(1) ^ lst[1]
        print 741, r741
    else:
        print 741, "error", String(last_error()).split(":")[0]
    end
    try:
        r742 = ord("A") + it
        print 742, r742
    else:
        print 742, "error", String(last_error()).split(":")[0]
    end
    try:
        r743 = ord("A") + ai
        print 743, r743
    else:
        print 743, "error", String(last_error()).split(":")[0]
    end
    try:
        r744 = ord("A") + 2
        print 744, r744
    else:
        print 744, "error", String(last_error()).split(":")[0]
    end
    try:
        r745 = ord("A") + neg
        print 745, r745
    else:
        print 745, "error", String(last_error()).split(":")[0]
    end
    try:
        r746 = ord("A") + ab
        print 746, r746
    else:
        print 746, "error", String(last_error()).split(":")[0]
    end
    try:
        r747 = ord("A") + lst[1]
        print 747, r747
    else:
        print 747, "error", String(last_error()).split(":")[0]
    end
    try:
        r748 = ord("A") - it
        print 748, r748
    else:
        print 748, "error", String(last_error()).split(":")[0]
    end
    try:
        r749 = ord("A") - ai
        print 749, r749
    else:
        print 749, "error", String(last_error()).split(":")[0]
    end
    try:
        r750 = ord("A") - 2
        print 750, r750
    else:
        print 750, "error", String(last_error()).split(":")[0]
    end
    try:
        r751 = ord("A") - neg
        print 751, r751
    else:
        print 751, "error", String(last_error()).split(":")[0]
    end
    try:
        r752 = ord("A") - ab
        print 752, r752
    else:
        print 752, "error", String(last_error()).split(":")[0]
    end
    try:
        r753 = ord("A") - lst[1]
        print 753, r753
    else:
        print 753, "error", String(last_error()).split(":")[0]
    end
    try:
        r754 = ord("A") * it
        print 754, r754
    else:
        print 754, "error", String(last_error()).split(":")[0]
    end
    try:
        r755 = ord("A") * ai
        print 755, r755
    else:
        print 755, "error", String(last_error()).split(":")[0]
    end
    try:
        r756 = ord("A") * 2
        print 756, r756
    else:
        print 756, "error", String(last_error()).split(":")[0]
    end
    try:
        r757 = ord("A") * neg
        print 757, r757
    else:
        print 757, "error", String(last_error()).split(":")[0]
    end
    try:
        r758 = ord("A") * ab
        print 758, r758
    else:
        print 758, "error", String(last_error()).split(":")[0]
    end
    try:
        r759 = ord("A") * lst[1]
        print 759, r759
    else:
        print 759, "error", String(last_error()).split(":")[0]
    end
    try:
        r760 = ord("A") // it
        print 760, r760
    else:
        print 760, "error", String(last_error()).split(":")[0]
    end
    try:
        r761 = ord("A") // ai
        print 761, r761
    else:
        print 761, "error", String(last_error()).split(":")[0]
    end
    try:
        r762 = ord("A") // 2
        print 762, r762
    else:
        print 762, "error", String(last_error()).split(":")[0]
    end
    try:
        r763 = ord("A") // neg
        print 763, r763
    else:
        print 763, "error", String(last_error()).split(":")[0]
    end
    try:
        r764 = ord("A") // ab
        print 764, r764
    else:
        print 764, "error", String(last_error()).split(":")[0]
    end
    try:
        r765 = ord("A") // lst[1]
        print 765, r765
    else:
        print 765, "error", String(last_error()).split(":")[0]
    end
    try:
        r766 = ord("A") % it
        print 766, r766
    else:
        print 766, "error", String(last_error()).split(":")[0]
    end
    try:
        r767 = ord("A") % ai
        print 767, r767
    else:
        print 767, "error", String(last_error()).split(":")[0]
    end
    try:
        r768 = ord("A") % 2
        print 768, r768
    else:
        print 768, "error", String(last_error()).split(":")[0]
    end
    try:
        r769 = ord("A") % neg
        print 769, r769
    else:
        print 769, "error", String(last_error()).split(":")[0]
    end
    try:
        r770 = ord("A") % ab
        print 770, r770
    else:
        print 770, "error", String(last_error()).split(":")[0]
    end
    try:
        r771 = ord("A") % lst[1]
        print 771, r771
    else:
        print 771, "error", String(last_error()).split(":")[0]
    end
    try:
        r772 = ord("A") & it
        print 772, r772
    else:
        print 772, "error", String(last_error()).split(":")[0]
    end
    try:
        r773 = ord("A") & ai
        print 773, r773
    else:
        print 773, "error", String(last_error()).split(":")[0]
    end
    try:
        r774 = ord("A") & 2
        print 774, r774
    else:
        print 774, "error", String(last_error()).split(":")[0]
    end
    try:
        r775 = ord("A") & neg
        print 775, r775
    else:
        print 775, "error", String(last_error()).split(":")[0]
    end
    try:
        r776 = ord("A") & ab
        print 776, r776
    else:
        print 776, "error", String(last_error()).split(":")[0]
    end
    try:
        r777 = ord("A") & lst[1]
        print 777, r777
    else:
        print 777, "error", String(last_error()).split(":")[0]
    end
    try:
        r778 = ord("A") | it
        print 778, r778
    else:
        print 778, "error", String(last_error()).split(":")[0]
    end
    try:
        r779 = ord("A") | ai
        print 779, r779
    else:
        print 779, "error", String(last_error()).split(":")[0]
    end
    try:
        r780 = ord("A") | 2
        print 780, r780
    else:
        print 780, "error", String(last_error()).split(":")[0]
    end
    try:
        r781 = ord("A") | neg
        print 781, r781
    else:
        print 781, "error", String(last_error()).split(":")[0]
    end
    try:
        r782 = ord("A") | ab
        print 782, r782
    else:
        print 782, "error", String(last_error()).split(":")[0]
    end
    try:
        r783 = ord("A") | lst[1]
        print 783, r783
    else:
        print 783, "error", String(last_error()).split(":")[0]
    end
    try:
        r784 = ord("A") << it
        print 784, r784
    else:
        print 784, "error", String(last_error()).split(":")[0]
    end
    try:
        r785 = ord("A") << ai
        print 785, r785
    else:
        print 785, "error", String(last_error()).split(":")[0]
    end
    try:
        r786 = ord("A") << 2
        print 786, r786
    else:
        print 786, "error", String(last_error()).split(":")[0]
    end
    try:
        r787 = ord("A") << ab
        print 787, r787
    else:
        print 787, "error", String(last_error()).split(":")[0]
    end
    try:
        r788 = ord("A") << lst[1]
        print 788, r788
    else:
        print 788, "error", String(last_error()).split(":")[0]
    end
    try:
        r789 = ord("A") >> it
        print 789, r789
    else:
        print 789, "error", String(last_error()).split(":")[0]
    end
    try:
        r790 = ord("A") >> ai
        print 790, r790
    else:
        print 790, "error", String(last_error()).split(":")[0]
    end
    try:
        r791 = ord("A") >> 2
        print 791, r791
    else:
        print 791, "error", String(last_error()).split(":")[0]
    end
    try:
        r792 = ord("A") >> ab
        print 792, r792
    else:
        print 792, "error", String(last_error()).split(":")[0]
    end
    try:
        r793 = ord("A") >> lst[1]
        print 793, r793
    else:
        print 793, "error", String(last_error()).split(":")[0]
    end
    try:
        r794 = ord("A") ^ it
        print 794, r794
    else:
        print 794, "error", String(last_error()).split(":")[0]
    end
    try:
        r795 = ord("A") ^ ai
        print 795, r795
    else:
        print 795, "error", String(last_error()).split(":")[0]
    end
    try:
        r796 = ord("A") ^ 2
        print 796, r796
    else:
        print 796, "error", String(last_error()).split(":")[0]
    end
    try:
        r797 = ord("A") ^ ab
        print 797, r797
    else:
        print 797, "error", String(last_error()).split(":")[0]
    end
    try:
        r798 = ord("A") ^ lst[1]
        print 798, r798
    else:
        print 798, "error", String(last_error()).split(":")[0]
    end
    try:
        r799 = abs(neg) + it
        print 799, r799
    else:
        print 799, "error", String(last_error()).split(":")[0]
    end
    try:
        r800 = abs(neg) + ai
        print 800, r800
    else:
        print 800, "error", String(last_error()).split(":")[0]
    end
end
function drive8(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r801 = abs(neg) + 2
        print 801, r801
    else:
        print 801, "error", String(last_error()).split(":")[0]
    end
    try:
        r802 = abs(neg) + neg
        print 802, r802
    else:
        print 802, "error", String(last_error()).split(":")[0]
    end
    try:
        r803 = abs(neg) + ab
        print 803, r803
    else:
        print 803, "error", String(last_error()).split(":")[0]
    end
    try:
        r804 = abs(neg) + lst[1]
        print 804, r804
    else:
        print 804, "error", String(last_error()).split(":")[0]
    end
    try:
        r805 = abs(neg) - it
        print 805, r805
    else:
        print 805, "error", String(last_error()).split(":")[0]
    end
    try:
        r806 = abs(neg) - ai
        print 806, r806
    else:
        print 806, "error", String(last_error()).split(":")[0]
    end
    try:
        r807 = abs(neg) - 2
        print 807, r807
    else:
        print 807, "error", String(last_error()).split(":")[0]
    end
    try:
        r808 = abs(neg) - neg
        print 808, r808
    else:
        print 808, "error", String(last_error()).split(":")[0]
    end
    try:
        r809 = abs(neg) - ab
        print 809, r809
    else:
        print 809, "error", String(last_error()).split(":")[0]
    end
    try:
        r810 = abs(neg) - lst[1]
        print 810, r810
    else:
        print 810, "error", String(last_error()).split(":")[0]
    end
    try:
        r811 = abs(neg) * it
        print 811, r811
    else:
        print 811, "error", String(last_error()).split(":")[0]
    end
    try:
        r812 = abs(neg) * ai
        print 812, r812
    else:
        print 812, "error", String(last_error()).split(":")[0]
    end
    try:
        r813 = abs(neg) * 2
        print 813, r813
    else:
        print 813, "error", String(last_error()).split(":")[0]
    end
    try:
        r814 = abs(neg) * neg
        print 814, r814
    else:
        print 814, "error", String(last_error()).split(":")[0]
    end
    try:
        r815 = abs(neg) * ab
        print 815, r815
    else:
        print 815, "error", String(last_error()).split(":")[0]
    end
    try:
        r816 = abs(neg) * lst[1]
        print 816, r816
    else:
        print 816, "error", String(last_error()).split(":")[0]
    end
    try:
        r817 = abs(neg) // it
        print 817, r817
    else:
        print 817, "error", String(last_error()).split(":")[0]
    end
    try:
        r818 = abs(neg) // ai
        print 818, r818
    else:
        print 818, "error", String(last_error()).split(":")[0]
    end
    try:
        r819 = abs(neg) // 2
        print 819, r819
    else:
        print 819, "error", String(last_error()).split(":")[0]
    end
    try:
        r820 = abs(neg) // neg
        print 820, r820
    else:
        print 820, "error", String(last_error()).split(":")[0]
    end
    try:
        r821 = abs(neg) // ab
        print 821, r821
    else:
        print 821, "error", String(last_error()).split(":")[0]
    end
    try:
        r822 = abs(neg) // lst[1]
        print 822, r822
    else:
        print 822, "error", String(last_error()).split(":")[0]
    end
    try:
        r823 = abs(neg) % it
        print 823, r823
    else:
        print 823, "error", String(last_error()).split(":")[0]
    end
    try:
        r824 = abs(neg) % ai
        print 824, r824
    else:
        print 824, "error", String(last_error()).split(":")[0]
    end
    try:
        r825 = abs(neg) % 2
        print 825, r825
    else:
        print 825, "error", String(last_error()).split(":")[0]
    end
    try:
        r826 = abs(neg) % neg
        print 826, r826
    else:
        print 826, "error", String(last_error()).split(":")[0]
    end
    try:
        r827 = abs(neg) % ab
        print 827, r827
    else:
        print 827, "error", String(last_error()).split(":")[0]
    end
    try:
        r828 = abs(neg) % lst[1]
        print 828, r828
    else:
        print 828, "error", String(last_error()).split(":")[0]
    end
    try:
        r829 = abs(neg) & it
        print 829, r829
    else:
        print 829, "error", String(last_error()).split(":")[0]
    end
    try:
        r830 = abs(neg) & ai
        print 830, r830
    else:
        print 830, "error", String(last_error()).split(":")[0]
    end
    try:
        r831 = abs(neg) & 2
        print 831, r831
    else:
        print 831, "error", String(last_error()).split(":")[0]
    end
    try:
        r832 = abs(neg) & neg
        print 832, r832
    else:
        print 832, "error", String(last_error()).split(":")[0]
    end
    try:
        r833 = abs(neg) & ab
        print 833, r833
    else:
        print 833, "error", String(last_error()).split(":")[0]
    end
    try:
        r834 = abs(neg) & lst[1]
        print 834, r834
    else:
        print 834, "error", String(last_error()).split(":")[0]
    end
    try:
        r835 = abs(neg) | it
        print 835, r835
    else:
        print 835, "error", String(last_error()).split(":")[0]
    end
    try:
        r836 = abs(neg) | ai
        print 836, r836
    else:
        print 836, "error", String(last_error()).split(":")[0]
    end
    try:
        r837 = abs(neg) | 2
        print 837, r837
    else:
        print 837, "error", String(last_error()).split(":")[0]
    end
    try:
        r838 = abs(neg) | neg
        print 838, r838
    else:
        print 838, "error", String(last_error()).split(":")[0]
    end
    try:
        r839 = abs(neg) | ab
        print 839, r839
    else:
        print 839, "error", String(last_error()).split(":")[0]
    end
    try:
        r840 = abs(neg) | lst[1]
        print 840, r840
    else:
        print 840, "error", String(last_error()).split(":")[0]
    end
    try:
        r841 = abs(neg) << it
        print 841, r841
    else:
        print 841, "error", String(last_error()).split(":")[0]
    end
    try:
        r842 = abs(neg) << ai
        print 842, r842
    else:
        print 842, "error", String(last_error()).split(":")[0]
    end
    try:
        r843 = abs(neg) << 2
        print 843, r843
    else:
        print 843, "error", String(last_error()).split(":")[0]
    end
    try:
        r844 = abs(neg) << ab
        print 844, r844
    else:
        print 844, "error", String(last_error()).split(":")[0]
    end
    try:
        r845 = abs(neg) << lst[1]
        print 845, r845
    else:
        print 845, "error", String(last_error()).split(":")[0]
    end
    try:
        r846 = abs(neg) >> it
        print 846, r846
    else:
        print 846, "error", String(last_error()).split(":")[0]
    end
    try:
        r847 = abs(neg) >> ai
        print 847, r847
    else:
        print 847, "error", String(last_error()).split(":")[0]
    end
    try:
        r848 = abs(neg) >> 2
        print 848, r848
    else:
        print 848, "error", String(last_error()).split(":")[0]
    end
    try:
        r849 = abs(neg) >> ab
        print 849, r849
    else:
        print 849, "error", String(last_error()).split(":")[0]
    end
    try:
        r850 = abs(neg) >> lst[1]
        print 850, r850
    else:
        print 850, "error", String(last_error()).split(":")[0]
    end
    try:
        r851 = abs(neg) ^ it
        print 851, r851
    else:
        print 851, "error", String(last_error()).split(":")[0]
    end
    try:
        r852 = abs(neg) ^ ai
        print 852, r852
    else:
        print 852, "error", String(last_error()).split(":")[0]
    end
    try:
        r853 = abs(neg) ^ 2
        print 853, r853
    else:
        print 853, "error", String(last_error()).split(":")[0]
    end
    try:
        r854 = abs(neg) ^ ab
        print 854, r854
    else:
        print 854, "error", String(last_error()).split(":")[0]
    end
    try:
        r855 = abs(neg) ^ lst[1]
        print 855, r855
    else:
        print 855, "error", String(last_error()).split(":")[0]
    end
    try:
        r856 = min(it, ai) + it
        print 856, r856
    else:
        print 856, "error", String(last_error()).split(":")[0]
    end
    try:
        r857 = min(it, ai) + ai
        print 857, r857
    else:
        print 857, "error", String(last_error()).split(":")[0]
    end
    try:
        r858 = min(it, ai) + 2
        print 858, r858
    else:
        print 858, "error", String(last_error()).split(":")[0]
    end
    try:
        r859 = min(it, ai) + neg
        print 859, r859
    else:
        print 859, "error", String(last_error()).split(":")[0]
    end
    try:
        r860 = min(it, ai) + ab
        print 860, r860
    else:
        print 860, "error", String(last_error()).split(":")[0]
    end
    try:
        r861 = min(it, ai) + lst[1]
        print 861, r861
    else:
        print 861, "error", String(last_error()).split(":")[0]
    end
    try:
        r862 = min(it, ai) - it
        print 862, r862
    else:
        print 862, "error", String(last_error()).split(":")[0]
    end
    try:
        r863 = min(it, ai) - ai
        print 863, r863
    else:
        print 863, "error", String(last_error()).split(":")[0]
    end
    try:
        r864 = min(it, ai) - 2
        print 864, r864
    else:
        print 864, "error", String(last_error()).split(":")[0]
    end
    try:
        r865 = min(it, ai) - neg
        print 865, r865
    else:
        print 865, "error", String(last_error()).split(":")[0]
    end
    try:
        r866 = min(it, ai) - ab
        print 866, r866
    else:
        print 866, "error", String(last_error()).split(":")[0]
    end
    try:
        r867 = min(it, ai) - lst[1]
        print 867, r867
    else:
        print 867, "error", String(last_error()).split(":")[0]
    end
    try:
        r868 = min(it, ai) * it
        print 868, r868
    else:
        print 868, "error", String(last_error()).split(":")[0]
    end
    try:
        r869 = min(it, ai) * ai
        print 869, r869
    else:
        print 869, "error", String(last_error()).split(":")[0]
    end
    try:
        r870 = min(it, ai) * 2
        print 870, r870
    else:
        print 870, "error", String(last_error()).split(":")[0]
    end
    try:
        r871 = min(it, ai) * neg
        print 871, r871
    else:
        print 871, "error", String(last_error()).split(":")[0]
    end
    try:
        r872 = min(it, ai) * ab
        print 872, r872
    else:
        print 872, "error", String(last_error()).split(":")[0]
    end
    try:
        r873 = min(it, ai) * lst[1]
        print 873, r873
    else:
        print 873, "error", String(last_error()).split(":")[0]
    end
    try:
        r874 = min(it, ai) // it
        print 874, r874
    else:
        print 874, "error", String(last_error()).split(":")[0]
    end
    try:
        r875 = min(it, ai) // ai
        print 875, r875
    else:
        print 875, "error", String(last_error()).split(":")[0]
    end
    try:
        r876 = min(it, ai) // 2
        print 876, r876
    else:
        print 876, "error", String(last_error()).split(":")[0]
    end
    try:
        r877 = min(it, ai) // neg
        print 877, r877
    else:
        print 877, "error", String(last_error()).split(":")[0]
    end
    try:
        r878 = min(it, ai) // ab
        print 878, r878
    else:
        print 878, "error", String(last_error()).split(":")[0]
    end
    try:
        r879 = min(it, ai) // lst[1]
        print 879, r879
    else:
        print 879, "error", String(last_error()).split(":")[0]
    end
    try:
        r880 = min(it, ai) % it
        print 880, r880
    else:
        print 880, "error", String(last_error()).split(":")[0]
    end
    try:
        r881 = min(it, ai) % ai
        print 881, r881
    else:
        print 881, "error", String(last_error()).split(":")[0]
    end
    try:
        r882 = min(it, ai) % 2
        print 882, r882
    else:
        print 882, "error", String(last_error()).split(":")[0]
    end
    try:
        r883 = min(it, ai) % neg
        print 883, r883
    else:
        print 883, "error", String(last_error()).split(":")[0]
    end
    try:
        r884 = min(it, ai) % ab
        print 884, r884
    else:
        print 884, "error", String(last_error()).split(":")[0]
    end
    try:
        r885 = min(it, ai) % lst[1]
        print 885, r885
    else:
        print 885, "error", String(last_error()).split(":")[0]
    end
    try:
        r886 = min(it, ai) & it
        print 886, r886
    else:
        print 886, "error", String(last_error()).split(":")[0]
    end
    try:
        r887 = min(it, ai) & ai
        print 887, r887
    else:
        print 887, "error", String(last_error()).split(":")[0]
    end
    try:
        r888 = min(it, ai) & 2
        print 888, r888
    else:
        print 888, "error", String(last_error()).split(":")[0]
    end
    try:
        r889 = min(it, ai) & neg
        print 889, r889
    else:
        print 889, "error", String(last_error()).split(":")[0]
    end
    try:
        r890 = min(it, ai) & ab
        print 890, r890
    else:
        print 890, "error", String(last_error()).split(":")[0]
    end
    try:
        r891 = min(it, ai) & lst[1]
        print 891, r891
    else:
        print 891, "error", String(last_error()).split(":")[0]
    end
    try:
        r892 = min(it, ai) | it
        print 892, r892
    else:
        print 892, "error", String(last_error()).split(":")[0]
    end
    try:
        r893 = min(it, ai) | ai
        print 893, r893
    else:
        print 893, "error", String(last_error()).split(":")[0]
    end
    try:
        r894 = min(it, ai) | 2
        print 894, r894
    else:
        print 894, "error", String(last_error()).split(":")[0]
    end
    try:
        r895 = min(it, ai) | neg
        print 895, r895
    else:
        print 895, "error", String(last_error()).split(":")[0]
    end
    try:
        r896 = min(it, ai) | ab
        print 896, r896
    else:
        print 896, "error", String(last_error()).split(":")[0]
    end
    try:
        r897 = min(it, ai) | lst[1]
        print 897, r897
    else:
        print 897, "error", String(last_error()).split(":")[0]
    end
    try:
        r898 = min(it, ai) << it
        print 898, r898
    else:
        print 898, "error", String(last_error()).split(":")[0]
    end
    try:
        r899 = min(it, ai) << ai
        print 899, r899
    else:
        print 899, "error", String(last_error()).split(":")[0]
    end
    try:
        r900 = min(it, ai) << 2
        print 900, r900
    else:
        print 900, "error", String(last_error()).split(":")[0]
    end
end
function drive9(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r901 = min(it, ai) << ab
        print 901, r901
    else:
        print 901, "error", String(last_error()).split(":")[0]
    end
    try:
        r902 = min(it, ai) << lst[1]
        print 902, r902
    else:
        print 902, "error", String(last_error()).split(":")[0]
    end
    try:
        r903 = min(it, ai) >> it
        print 903, r903
    else:
        print 903, "error", String(last_error()).split(":")[0]
    end
    try:
        r904 = min(it, ai) >> ai
        print 904, r904
    else:
        print 904, "error", String(last_error()).split(":")[0]
    end
    try:
        r905 = min(it, ai) >> 2
        print 905, r905
    else:
        print 905, "error", String(last_error()).split(":")[0]
    end
    try:
        r906 = min(it, ai) >> ab
        print 906, r906
    else:
        print 906, "error", String(last_error()).split(":")[0]
    end
    try:
        r907 = min(it, ai) >> lst[1]
        print 907, r907
    else:
        print 907, "error", String(last_error()).split(":")[0]
    end
    try:
        r908 = min(it, ai) ^ it
        print 908, r908
    else:
        print 908, "error", String(last_error()).split(":")[0]
    end
    try:
        r909 = min(it, ai) ^ ai
        print 909, r909
    else:
        print 909, "error", String(last_error()).split(":")[0]
    end
    try:
        r910 = min(it, ai) ^ 2
        print 910, r910
    else:
        print 910, "error", String(last_error()).split(":")[0]
    end
    try:
        r911 = min(it, ai) ^ ab
        print 911, r911
    else:
        print 911, "error", String(last_error()).split(":")[0]
    end
    try:
        r912 = min(it, ai) ^ lst[1]
        print 912, r912
    else:
        print 912, "error", String(last_error()).split(":")[0]
    end
    try:
        r913 = max(ai, 3) + it
        print 913, r913
    else:
        print 913, "error", String(last_error()).split(":")[0]
    end
    try:
        r914 = max(ai, 3) + ai
        print 914, r914
    else:
        print 914, "error", String(last_error()).split(":")[0]
    end
    try:
        r915 = max(ai, 3) + 2
        print 915, r915
    else:
        print 915, "error", String(last_error()).split(":")[0]
    end
    try:
        r916 = max(ai, 3) + neg
        print 916, r916
    else:
        print 916, "error", String(last_error()).split(":")[0]
    end
    try:
        r917 = max(ai, 3) + ab
        print 917, r917
    else:
        print 917, "error", String(last_error()).split(":")[0]
    end
    try:
        r918 = max(ai, 3) + lst[1]
        print 918, r918
    else:
        print 918, "error", String(last_error()).split(":")[0]
    end
    try:
        r919 = max(ai, 3) - it
        print 919, r919
    else:
        print 919, "error", String(last_error()).split(":")[0]
    end
    try:
        r920 = max(ai, 3) - ai
        print 920, r920
    else:
        print 920, "error", String(last_error()).split(":")[0]
    end
    try:
        r921 = max(ai, 3) - 2
        print 921, r921
    else:
        print 921, "error", String(last_error()).split(":")[0]
    end
    try:
        r922 = max(ai, 3) - neg
        print 922, r922
    else:
        print 922, "error", String(last_error()).split(":")[0]
    end
    try:
        r923 = max(ai, 3) - ab
        print 923, r923
    else:
        print 923, "error", String(last_error()).split(":")[0]
    end
    try:
        r924 = max(ai, 3) - lst[1]
        print 924, r924
    else:
        print 924, "error", String(last_error()).split(":")[0]
    end
    try:
        r925 = max(ai, 3) * it
        print 925, r925
    else:
        print 925, "error", String(last_error()).split(":")[0]
    end
    try:
        r926 = max(ai, 3) * ai
        print 926, r926
    else:
        print 926, "error", String(last_error()).split(":")[0]
    end
    try:
        r927 = max(ai, 3) * 2
        print 927, r927
    else:
        print 927, "error", String(last_error()).split(":")[0]
    end
    try:
        r928 = max(ai, 3) * neg
        print 928, r928
    else:
        print 928, "error", String(last_error()).split(":")[0]
    end
    try:
        r929 = max(ai, 3) * ab
        print 929, r929
    else:
        print 929, "error", String(last_error()).split(":")[0]
    end
    try:
        r930 = max(ai, 3) * lst[1]
        print 930, r930
    else:
        print 930, "error", String(last_error()).split(":")[0]
    end
    try:
        r931 = max(ai, 3) // it
        print 931, r931
    else:
        print 931, "error", String(last_error()).split(":")[0]
    end
    try:
        r932 = max(ai, 3) // ai
        print 932, r932
    else:
        print 932, "error", String(last_error()).split(":")[0]
    end
    try:
        r933 = max(ai, 3) // 2
        print 933, r933
    else:
        print 933, "error", String(last_error()).split(":")[0]
    end
    try:
        r934 = max(ai, 3) // neg
        print 934, r934
    else:
        print 934, "error", String(last_error()).split(":")[0]
    end
    try:
        r935 = max(ai, 3) // ab
        print 935, r935
    else:
        print 935, "error", String(last_error()).split(":")[0]
    end
    try:
        r936 = max(ai, 3) // lst[1]
        print 936, r936
    else:
        print 936, "error", String(last_error()).split(":")[0]
    end
    try:
        r937 = max(ai, 3) % it
        print 937, r937
    else:
        print 937, "error", String(last_error()).split(":")[0]
    end
    try:
        r938 = max(ai, 3) % ai
        print 938, r938
    else:
        print 938, "error", String(last_error()).split(":")[0]
    end
    try:
        r939 = max(ai, 3) % 2
        print 939, r939
    else:
        print 939, "error", String(last_error()).split(":")[0]
    end
    try:
        r940 = max(ai, 3) % neg
        print 940, r940
    else:
        print 940, "error", String(last_error()).split(":")[0]
    end
    try:
        r941 = max(ai, 3) % ab
        print 941, r941
    else:
        print 941, "error", String(last_error()).split(":")[0]
    end
    try:
        r942 = max(ai, 3) % lst[1]
        print 942, r942
    else:
        print 942, "error", String(last_error()).split(":")[0]
    end
    try:
        r943 = max(ai, 3) & it
        print 943, r943
    else:
        print 943, "error", String(last_error()).split(":")[0]
    end
    try:
        r944 = max(ai, 3) & ai
        print 944, r944
    else:
        print 944, "error", String(last_error()).split(":")[0]
    end
    try:
        r945 = max(ai, 3) & 2
        print 945, r945
    else:
        print 945, "error", String(last_error()).split(":")[0]
    end
    try:
        r946 = max(ai, 3) & neg
        print 946, r946
    else:
        print 946, "error", String(last_error()).split(":")[0]
    end
    try:
        r947 = max(ai, 3) & ab
        print 947, r947
    else:
        print 947, "error", String(last_error()).split(":")[0]
    end
    try:
        r948 = max(ai, 3) & lst[1]
        print 948, r948
    else:
        print 948, "error", String(last_error()).split(":")[0]
    end
    try:
        r949 = max(ai, 3) | it
        print 949, r949
    else:
        print 949, "error", String(last_error()).split(":")[0]
    end
    try:
        r950 = max(ai, 3) | ai
        print 950, r950
    else:
        print 950, "error", String(last_error()).split(":")[0]
    end
    try:
        r951 = max(ai, 3) | 2
        print 951, r951
    else:
        print 951, "error", String(last_error()).split(":")[0]
    end
    try:
        r952 = max(ai, 3) | neg
        print 952, r952
    else:
        print 952, "error", String(last_error()).split(":")[0]
    end
    try:
        r953 = max(ai, 3) | ab
        print 953, r953
    else:
        print 953, "error", String(last_error()).split(":")[0]
    end
    try:
        r954 = max(ai, 3) | lst[1]
        print 954, r954
    else:
        print 954, "error", String(last_error()).split(":")[0]
    end
    try:
        r955 = max(ai, 3) << it
        print 955, r955
    else:
        print 955, "error", String(last_error()).split(":")[0]
    end
    try:
        r956 = max(ai, 3) << ai
        print 956, r956
    else:
        print 956, "error", String(last_error()).split(":")[0]
    end
    try:
        r957 = max(ai, 3) << 2
        print 957, r957
    else:
        print 957, "error", String(last_error()).split(":")[0]
    end
    try:
        r958 = max(ai, 3) << ab
        print 958, r958
    else:
        print 958, "error", String(last_error()).split(":")[0]
    end
    try:
        r959 = max(ai, 3) << lst[1]
        print 959, r959
    else:
        print 959, "error", String(last_error()).split(":")[0]
    end
    try:
        r960 = max(ai, 3) >> it
        print 960, r960
    else:
        print 960, "error", String(last_error()).split(":")[0]
    end
    try:
        r961 = max(ai, 3) >> ai
        print 961, r961
    else:
        print 961, "error", String(last_error()).split(":")[0]
    end
    try:
        r962 = max(ai, 3) >> 2
        print 962, r962
    else:
        print 962, "error", String(last_error()).split(":")[0]
    end
    try:
        r963 = max(ai, 3) >> ab
        print 963, r963
    else:
        print 963, "error", String(last_error()).split(":")[0]
    end
    try:
        r964 = max(ai, 3) >> lst[1]
        print 964, r964
    else:
        print 964, "error", String(last_error()).split(":")[0]
    end
    try:
        r965 = max(ai, 3) ^ it
        print 965, r965
    else:
        print 965, "error", String(last_error()).split(":")[0]
    end
    try:
        r966 = max(ai, 3) ^ ai
        print 966, r966
    else:
        print 966, "error", String(last_error()).split(":")[0]
    end
    try:
        r967 = max(ai, 3) ^ 2
        print 967, r967
    else:
        print 967, "error", String(last_error()).split(":")[0]
    end
    try:
        r968 = max(ai, 3) ^ ab
        print 968, r968
    else:
        print 968, "error", String(last_error()).split(":")[0]
    end
    try:
        r969 = max(ai, 3) ^ lst[1]
        print 969, r969
    else:
        print 969, "error", String(last_error()).split(":")[0]
    end
    try:
        r970 = Int(fl) + it
        print 970, r970
    else:
        print 970, "error", String(last_error()).split(":")[0]
    end
    try:
        r971 = Int(fl) + ai
        print 971, r971
    else:
        print 971, "error", String(last_error()).split(":")[0]
    end
    try:
        r972 = Int(fl) + 2
        print 972, r972
    else:
        print 972, "error", String(last_error()).split(":")[0]
    end
    try:
        r973 = Int(fl) + neg
        print 973, r973
    else:
        print 973, "error", String(last_error()).split(":")[0]
    end
    try:
        r974 = Int(fl) + ab
        print 974, r974
    else:
        print 974, "error", String(last_error()).split(":")[0]
    end
    try:
        r975 = Int(fl) + lst[1]
        print 975, r975
    else:
        print 975, "error", String(last_error()).split(":")[0]
    end
    try:
        r976 = Int(fl) - it
        print 976, r976
    else:
        print 976, "error", String(last_error()).split(":")[0]
    end
    try:
        r977 = Int(fl) - ai
        print 977, r977
    else:
        print 977, "error", String(last_error()).split(":")[0]
    end
    try:
        r978 = Int(fl) - 2
        print 978, r978
    else:
        print 978, "error", String(last_error()).split(":")[0]
    end
    try:
        r979 = Int(fl) - neg
        print 979, r979
    else:
        print 979, "error", String(last_error()).split(":")[0]
    end
    try:
        r980 = Int(fl) - ab
        print 980, r980
    else:
        print 980, "error", String(last_error()).split(":")[0]
    end
    try:
        r981 = Int(fl) - lst[1]
        print 981, r981
    else:
        print 981, "error", String(last_error()).split(":")[0]
    end
    try:
        r982 = Int(fl) * it
        print 982, r982
    else:
        print 982, "error", String(last_error()).split(":")[0]
    end
    try:
        r983 = Int(fl) * ai
        print 983, r983
    else:
        print 983, "error", String(last_error()).split(":")[0]
    end
    try:
        r984 = Int(fl) * 2
        print 984, r984
    else:
        print 984, "error", String(last_error()).split(":")[0]
    end
    try:
        r985 = Int(fl) * neg
        print 985, r985
    else:
        print 985, "error", String(last_error()).split(":")[0]
    end
    try:
        r986 = Int(fl) * ab
        print 986, r986
    else:
        print 986, "error", String(last_error()).split(":")[0]
    end
    try:
        r987 = Int(fl) * lst[1]
        print 987, r987
    else:
        print 987, "error", String(last_error()).split(":")[0]
    end
    try:
        r988 = Int(fl) // it
        print 988, r988
    else:
        print 988, "error", String(last_error()).split(":")[0]
    end
    try:
        r989 = Int(fl) // ai
        print 989, r989
    else:
        print 989, "error", String(last_error()).split(":")[0]
    end
    try:
        r990 = Int(fl) // 2
        print 990, r990
    else:
        print 990, "error", String(last_error()).split(":")[0]
    end
    try:
        r991 = Int(fl) // neg
        print 991, r991
    else:
        print 991, "error", String(last_error()).split(":")[0]
    end
    try:
        r992 = Int(fl) // ab
        print 992, r992
    else:
        print 992, "error", String(last_error()).split(":")[0]
    end
    try:
        r993 = Int(fl) // lst[1]
        print 993, r993
    else:
        print 993, "error", String(last_error()).split(":")[0]
    end
    try:
        r994 = Int(fl) % it
        print 994, r994
    else:
        print 994, "error", String(last_error()).split(":")[0]
    end
    try:
        r995 = Int(fl) % ai
        print 995, r995
    else:
        print 995, "error", String(last_error()).split(":")[0]
    end
    try:
        r996 = Int(fl) % 2
        print 996, r996
    else:
        print 996, "error", String(last_error()).split(":")[0]
    end
    try:
        r997 = Int(fl) % neg
        print 997, r997
    else:
        print 997, "error", String(last_error()).split(":")[0]
    end
    try:
        r998 = Int(fl) % ab
        print 998, r998
    else:
        print 998, "error", String(last_error()).split(":")[0]
    end
    try:
        r999 = Int(fl) % lst[1]
        print 999, r999
    else:
        print 999, "error", String(last_error()).split(":")[0]
    end
    try:
        r1000 = Int(fl) & it
        print 1000, r1000
    else:
        print 1000, "error", String(last_error()).split(":")[0]
    end
end
function drive10(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r1001 = Int(fl) & ai
        print 1001, r1001
    else:
        print 1001, "error", String(last_error()).split(":")[0]
    end
    try:
        r1002 = Int(fl) & 2
        print 1002, r1002
    else:
        print 1002, "error", String(last_error()).split(":")[0]
    end
    try:
        r1003 = Int(fl) & neg
        print 1003, r1003
    else:
        print 1003, "error", String(last_error()).split(":")[0]
    end
    try:
        r1004 = Int(fl) & ab
        print 1004, r1004
    else:
        print 1004, "error", String(last_error()).split(":")[0]
    end
    try:
        r1005 = Int(fl) & lst[1]
        print 1005, r1005
    else:
        print 1005, "error", String(last_error()).split(":")[0]
    end
    try:
        r1006 = Int(fl) | it
        print 1006, r1006
    else:
        print 1006, "error", String(last_error()).split(":")[0]
    end
    try:
        r1007 = Int(fl) | ai
        print 1007, r1007
    else:
        print 1007, "error", String(last_error()).split(":")[0]
    end
    try:
        r1008 = Int(fl) | 2
        print 1008, r1008
    else:
        print 1008, "error", String(last_error()).split(":")[0]
    end
    try:
        r1009 = Int(fl) | neg
        print 1009, r1009
    else:
        print 1009, "error", String(last_error()).split(":")[0]
    end
    try:
        r1010 = Int(fl) | ab
        print 1010, r1010
    else:
        print 1010, "error", String(last_error()).split(":")[0]
    end
    try:
        r1011 = Int(fl) | lst[1]
        print 1011, r1011
    else:
        print 1011, "error", String(last_error()).split(":")[0]
    end
    try:
        r1012 = Int(fl) << it
        print 1012, r1012
    else:
        print 1012, "error", String(last_error()).split(":")[0]
    end
    try:
        r1013 = Int(fl) << ai
        print 1013, r1013
    else:
        print 1013, "error", String(last_error()).split(":")[0]
    end
    try:
        r1014 = Int(fl) << 2
        print 1014, r1014
    else:
        print 1014, "error", String(last_error()).split(":")[0]
    end
    try:
        r1015 = Int(fl) << ab
        print 1015, r1015
    else:
        print 1015, "error", String(last_error()).split(":")[0]
    end
    try:
        r1016 = Int(fl) << lst[1]
        print 1016, r1016
    else:
        print 1016, "error", String(last_error()).split(":")[0]
    end
    try:
        r1017 = Int(fl) >> it
        print 1017, r1017
    else:
        print 1017, "error", String(last_error()).split(":")[0]
    end
    try:
        r1018 = Int(fl) >> ai
        print 1018, r1018
    else:
        print 1018, "error", String(last_error()).split(":")[0]
    end
    try:
        r1019 = Int(fl) >> 2
        print 1019, r1019
    else:
        print 1019, "error", String(last_error()).split(":")[0]
    end
    try:
        r1020 = Int(fl) >> ab
        print 1020, r1020
    else:
        print 1020, "error", String(last_error()).split(":")[0]
    end
    try:
        r1021 = Int(fl) >> lst[1]
        print 1021, r1021
    else:
        print 1021, "error", String(last_error()).split(":")[0]
    end
    try:
        r1022 = Int(fl) ^ it
        print 1022, r1022
    else:
        print 1022, "error", String(last_error()).split(":")[0]
    end
    try:
        r1023 = Int(fl) ^ ai
        print 1023, r1023
    else:
        print 1023, "error", String(last_error()).split(":")[0]
    end
    try:
        r1024 = Int(fl) ^ 2
        print 1024, r1024
    else:
        print 1024, "error", String(last_error()).split(":")[0]
    end
    try:
        r1025 = Int(fl) ^ ab
        print 1025, r1025
    else:
        print 1025, "error", String(last_error()).split(":")[0]
    end
    try:
        r1026 = Int(fl) ^ lst[1]
        print 1026, r1026
    else:
        print 1026, "error", String(last_error()).split(":")[0]
    end
    try:
        r1027 = Int("42") + it
        print 1027, r1027
    else:
        print 1027, "error", String(last_error()).split(":")[0]
    end
    try:
        r1028 = Int("42") + ai
        print 1028, r1028
    else:
        print 1028, "error", String(last_error()).split(":")[0]
    end
    try:
        r1029 = Int("42") + 2
        print 1029, r1029
    else:
        print 1029, "error", String(last_error()).split(":")[0]
    end
    try:
        r1030 = Int("42") + neg
        print 1030, r1030
    else:
        print 1030, "error", String(last_error()).split(":")[0]
    end
    try:
        r1031 = Int("42") + ab
        print 1031, r1031
    else:
        print 1031, "error", String(last_error()).split(":")[0]
    end
    try:
        r1032 = Int("42") + lst[1]
        print 1032, r1032
    else:
        print 1032, "error", String(last_error()).split(":")[0]
    end
    try:
        r1033 = Int("42") - it
        print 1033, r1033
    else:
        print 1033, "error", String(last_error()).split(":")[0]
    end
    try:
        r1034 = Int("42") - ai
        print 1034, r1034
    else:
        print 1034, "error", String(last_error()).split(":")[0]
    end
    try:
        r1035 = Int("42") - 2
        print 1035, r1035
    else:
        print 1035, "error", String(last_error()).split(":")[0]
    end
    try:
        r1036 = Int("42") - neg
        print 1036, r1036
    else:
        print 1036, "error", String(last_error()).split(":")[0]
    end
    try:
        r1037 = Int("42") - ab
        print 1037, r1037
    else:
        print 1037, "error", String(last_error()).split(":")[0]
    end
    try:
        r1038 = Int("42") - lst[1]
        print 1038, r1038
    else:
        print 1038, "error", String(last_error()).split(":")[0]
    end
    try:
        r1039 = Int("42") * it
        print 1039, r1039
    else:
        print 1039, "error", String(last_error()).split(":")[0]
    end
    try:
        r1040 = Int("42") * ai
        print 1040, r1040
    else:
        print 1040, "error", String(last_error()).split(":")[0]
    end
    try:
        r1041 = Int("42") * 2
        print 1041, r1041
    else:
        print 1041, "error", String(last_error()).split(":")[0]
    end
    try:
        r1042 = Int("42") * neg
        print 1042, r1042
    else:
        print 1042, "error", String(last_error()).split(":")[0]
    end
    try:
        r1043 = Int("42") * ab
        print 1043, r1043
    else:
        print 1043, "error", String(last_error()).split(":")[0]
    end
    try:
        r1044 = Int("42") * lst[1]
        print 1044, r1044
    else:
        print 1044, "error", String(last_error()).split(":")[0]
    end
    try:
        r1045 = Int("42") // it
        print 1045, r1045
    else:
        print 1045, "error", String(last_error()).split(":")[0]
    end
    try:
        r1046 = Int("42") // ai
        print 1046, r1046
    else:
        print 1046, "error", String(last_error()).split(":")[0]
    end
    try:
        r1047 = Int("42") // 2
        print 1047, r1047
    else:
        print 1047, "error", String(last_error()).split(":")[0]
    end
    try:
        r1048 = Int("42") // neg
        print 1048, r1048
    else:
        print 1048, "error", String(last_error()).split(":")[0]
    end
    try:
        r1049 = Int("42") // ab
        print 1049, r1049
    else:
        print 1049, "error", String(last_error()).split(":")[0]
    end
    try:
        r1050 = Int("42") // lst[1]
        print 1050, r1050
    else:
        print 1050, "error", String(last_error()).split(":")[0]
    end
    try:
        r1051 = Int("42") % it
        print 1051, r1051
    else:
        print 1051, "error", String(last_error()).split(":")[0]
    end
    try:
        r1052 = Int("42") % ai
        print 1052, r1052
    else:
        print 1052, "error", String(last_error()).split(":")[0]
    end
    try:
        r1053 = Int("42") % 2
        print 1053, r1053
    else:
        print 1053, "error", String(last_error()).split(":")[0]
    end
    try:
        r1054 = Int("42") % neg
        print 1054, r1054
    else:
        print 1054, "error", String(last_error()).split(":")[0]
    end
    try:
        r1055 = Int("42") % ab
        print 1055, r1055
    else:
        print 1055, "error", String(last_error()).split(":")[0]
    end
    try:
        r1056 = Int("42") % lst[1]
        print 1056, r1056
    else:
        print 1056, "error", String(last_error()).split(":")[0]
    end
    try:
        r1057 = Int("42") & it
        print 1057, r1057
    else:
        print 1057, "error", String(last_error()).split(":")[0]
    end
    try:
        r1058 = Int("42") & ai
        print 1058, r1058
    else:
        print 1058, "error", String(last_error()).split(":")[0]
    end
    try:
        r1059 = Int("42") & 2
        print 1059, r1059
    else:
        print 1059, "error", String(last_error()).split(":")[0]
    end
    try:
        r1060 = Int("42") & neg
        print 1060, r1060
    else:
        print 1060, "error", String(last_error()).split(":")[0]
    end
    try:
        r1061 = Int("42") & ab
        print 1061, r1061
    else:
        print 1061, "error", String(last_error()).split(":")[0]
    end
    try:
        r1062 = Int("42") & lst[1]
        print 1062, r1062
    else:
        print 1062, "error", String(last_error()).split(":")[0]
    end
    try:
        r1063 = Int("42") | it
        print 1063, r1063
    else:
        print 1063, "error", String(last_error()).split(":")[0]
    end
    try:
        r1064 = Int("42") | ai
        print 1064, r1064
    else:
        print 1064, "error", String(last_error()).split(":")[0]
    end
    try:
        r1065 = Int("42") | 2
        print 1065, r1065
    else:
        print 1065, "error", String(last_error()).split(":")[0]
    end
    try:
        r1066 = Int("42") | neg
        print 1066, r1066
    else:
        print 1066, "error", String(last_error()).split(":")[0]
    end
    try:
        r1067 = Int("42") | ab
        print 1067, r1067
    else:
        print 1067, "error", String(last_error()).split(":")[0]
    end
    try:
        r1068 = Int("42") | lst[1]
        print 1068, r1068
    else:
        print 1068, "error", String(last_error()).split(":")[0]
    end
    try:
        r1069 = Int("42") << it
        print 1069, r1069
    else:
        print 1069, "error", String(last_error()).split(":")[0]
    end
    try:
        r1070 = Int("42") << ai
        print 1070, r1070
    else:
        print 1070, "error", String(last_error()).split(":")[0]
    end
    try:
        r1071 = Int("42") << 2
        print 1071, r1071
    else:
        print 1071, "error", String(last_error()).split(":")[0]
    end
    try:
        r1072 = Int("42") << ab
        print 1072, r1072
    else:
        print 1072, "error", String(last_error()).split(":")[0]
    end
    try:
        r1073 = Int("42") << lst[1]
        print 1073, r1073
    else:
        print 1073, "error", String(last_error()).split(":")[0]
    end
    try:
        r1074 = Int("42") >> it
        print 1074, r1074
    else:
        print 1074, "error", String(last_error()).split(":")[0]
    end
    try:
        r1075 = Int("42") >> ai
        print 1075, r1075
    else:
        print 1075, "error", String(last_error()).split(":")[0]
    end
    try:
        r1076 = Int("42") >> 2
        print 1076, r1076
    else:
        print 1076, "error", String(last_error()).split(":")[0]
    end
    try:
        r1077 = Int("42") >> ab
        print 1077, r1077
    else:
        print 1077, "error", String(last_error()).split(":")[0]
    end
    try:
        r1078 = Int("42") >> lst[1]
        print 1078, r1078
    else:
        print 1078, "error", String(last_error()).split(":")[0]
    end
    try:
        r1079 = Int("42") ^ it
        print 1079, r1079
    else:
        print 1079, "error", String(last_error()).split(":")[0]
    end
    try:
        r1080 = Int("42") ^ ai
        print 1080, r1080
    else:
        print 1080, "error", String(last_error()).split(":")[0]
    end
    try:
        r1081 = Int("42") ^ 2
        print 1081, r1081
    else:
        print 1081, "error", String(last_error()).split(":")[0]
    end
    try:
        r1082 = Int("42") ^ ab
        print 1082, r1082
    else:
        print 1082, "error", String(last_error()).split(":")[0]
    end
    try:
        r1083 = Int("42") ^ lst[1]
        print 1083, r1083
    else:
        print 1083, "error", String(last_error()).split(":")[0]
    end
    k1084 = 10
    k1084 += ai
    k1084 += 3
    print 1084, k1084
    m1085 = 10
    m1085 = m1085 + lst[1]
    print 1085, m1085
    k1086 = 10
    k1086 -= ai
    k1086 -= 3
    print 1086, k1086
    m1087 = 10
    m1087 = m1087 - lst[1]
    print 1087, m1087
    k1088 = 10
    k1088 *= ai
    k1088 *= 3
    print 1088, k1088
    m1089 = 10
    m1089 = m1089 * lst[1]
    print 1089, m1089
    k1090 = 10
    k1090 = k1090 // ai
    k1090 = k1090 // 3
    print 1090, k1090
    m1091 = 10
    m1091 = m1091 // lst[1]
    print 1091, m1091
    k1092 = 10
    k1092 = k1092 % ai
    k1092 = k1092 % 3
    print 1092, k1092
    m1093 = 10
    m1093 = m1093 % lst[1]
    print 1093, m1093
    try:
        r1094 = it < it
        print 1094, r1094
    else:
        print 1094, "error", String(last_error()).split(":")[0]
    end
    try:
        r1095 = it <= it
        print 1095, r1095
    else:
        print 1095, "error", String(last_error()).split(":")[0]
    end
    try:
        r1096 = it == it
        print 1096, r1096
    else:
        print 1096, "error", String(last_error()).split(":")[0]
    end
    try:
        r1097 = it != it
        print 1097, r1097
    else:
        print 1097, "error", String(last_error()).split(":")[0]
    end
    try:
        r1098 = it > it
        print 1098, r1098
    else:
        print 1098, "error", String(last_error()).split(":")[0]
    end
    try:
        r1099 = it >= it
        print 1099, r1099
    else:
        print 1099, "error", String(last_error()).split(":")[0]
    end
    try:
        r1100 = it < 5
        print 1100, r1100
    else:
        print 1100, "error", String(last_error()).split(":")[0]
    end
end
function drive11(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r1101 = it <= 5
        print 1101, r1101
    else:
        print 1101, "error", String(last_error()).split(":")[0]
    end
    try:
        r1102 = it == 5
        print 1102, r1102
    else:
        print 1102, "error", String(last_error()).split(":")[0]
    end
    try:
        r1103 = it != 5
        print 1103, r1103
    else:
        print 1103, "error", String(last_error()).split(":")[0]
    end
    try:
        r1104 = it > 5
        print 1104, r1104
    else:
        print 1104, "error", String(last_error()).split(":")[0]
    end
    try:
        r1105 = it >= 5
        print 1105, r1105
    else:
        print 1105, "error", String(last_error()).split(":")[0]
    end
    try:
        r1106 = it < neg
        print 1106, r1106
    else:
        print 1106, "error", String(last_error()).split(":")[0]
    end
    try:
        r1107 = it <= neg
        print 1107, r1107
    else:
        print 1107, "error", String(last_error()).split(":")[0]
    end
    try:
        r1108 = it == neg
        print 1108, r1108
    else:
        print 1108, "error", String(last_error()).split(":")[0]
    end
    try:
        r1109 = it != neg
        print 1109, r1109
    else:
        print 1109, "error", String(last_error()).split(":")[0]
    end
    try:
        r1110 = it > neg
        print 1110, r1110
    else:
        print 1110, "error", String(last_error()).split(":")[0]
    end
    try:
        r1111 = it >= neg
        print 1111, r1111
    else:
        print 1111, "error", String(last_error()).split(":")[0]
    end
    try:
        r1112 = it < fl
        print 1112, r1112
    else:
        print 1112, "error", String(last_error()).split(":")[0]
    end
    try:
        r1113 = it <= fl
        print 1113, r1113
    else:
        print 1113, "error", String(last_error()).split(":")[0]
    end
    try:
        r1114 = it == fl
        print 1114, r1114
    else:
        print 1114, "error", String(last_error()).split(":")[0]
    end
    try:
        r1115 = it != fl
        print 1115, r1115
    else:
        print 1115, "error", String(last_error()).split(":")[0]
    end
    try:
        r1116 = it > fl
        print 1116, r1116
    else:
        print 1116, "error", String(last_error()).split(":")[0]
    end
    try:
        r1117 = it >= fl
        print 1117, r1117
    else:
        print 1117, "error", String(last_error()).split(":")[0]
    end
    try:
        r1118 = it < lst[0]
        print 1118, r1118
    else:
        print 1118, "error", String(last_error()).split(":")[0]
    end
    try:
        r1119 = it <= lst[0]
        print 1119, r1119
    else:
        print 1119, "error", String(last_error()).split(":")[0]
    end
    try:
        r1120 = it == lst[0]
        print 1120, r1120
    else:
        print 1120, "error", String(last_error()).split(":")[0]
    end
    try:
        r1121 = it != lst[0]
        print 1121, r1121
    else:
        print 1121, "error", String(last_error()).split(":")[0]
    end
    try:
        r1122 = it > lst[0]
        print 1122, r1122
    else:
        print 1122, "error", String(last_error()).split(":")[0]
    end
    try:
        r1123 = it >= lst[0]
        print 1123, r1123
    else:
        print 1123, "error", String(last_error()).split(":")[0]
    end
    try:
        r1124 = it < ab
        print 1124, r1124
    else:
        print 1124, "error", String(last_error()).split(":")[0]
    end
    try:
        r1125 = it <= ab
        print 1125, r1125
    else:
        print 1125, "error", String(last_error()).split(":")[0]
    end
    try:
        r1126 = it == ab
        print 1126, r1126
    else:
        print 1126, "error", String(last_error()).split(":")[0]
    end
    try:
        r1127 = it != ab
        print 1127, r1127
    else:
        print 1127, "error", String(last_error()).split(":")[0]
    end
    try:
        r1128 = it > ab
        print 1128, r1128
    else:
        print 1128, "error", String(last_error()).split(":")[0]
    end
    try:
        r1129 = it >= ab
        print 1129, r1129
    else:
        print 1129, "error", String(last_error()).split(":")[0]
    end
    try:
        r1130 = ai < it
        print 1130, r1130
    else:
        print 1130, "error", String(last_error()).split(":")[0]
    end
    try:
        r1131 = ai <= it
        print 1131, r1131
    else:
        print 1131, "error", String(last_error()).split(":")[0]
    end
    try:
        r1132 = ai == it
        print 1132, r1132
    else:
        print 1132, "error", String(last_error()).split(":")[0]
    end
    try:
        r1133 = ai != it
        print 1133, r1133
    else:
        print 1133, "error", String(last_error()).split(":")[0]
    end
    try:
        r1134 = ai > it
        print 1134, r1134
    else:
        print 1134, "error", String(last_error()).split(":")[0]
    end
    try:
        r1135 = ai >= it
        print 1135, r1135
    else:
        print 1135, "error", String(last_error()).split(":")[0]
    end
    try:
        r1136 = ai < 5
        print 1136, r1136
    else:
        print 1136, "error", String(last_error()).split(":")[0]
    end
    try:
        r1137 = ai <= 5
        print 1137, r1137
    else:
        print 1137, "error", String(last_error()).split(":")[0]
    end
    try:
        r1138 = ai == 5
        print 1138, r1138
    else:
        print 1138, "error", String(last_error()).split(":")[0]
    end
    try:
        r1139 = ai != 5
        print 1139, r1139
    else:
        print 1139, "error", String(last_error()).split(":")[0]
    end
    try:
        r1140 = ai > 5
        print 1140, r1140
    else:
        print 1140, "error", String(last_error()).split(":")[0]
    end
    try:
        r1141 = ai >= 5
        print 1141, r1141
    else:
        print 1141, "error", String(last_error()).split(":")[0]
    end
    try:
        r1142 = ai < neg
        print 1142, r1142
    else:
        print 1142, "error", String(last_error()).split(":")[0]
    end
    try:
        r1143 = ai <= neg
        print 1143, r1143
    else:
        print 1143, "error", String(last_error()).split(":")[0]
    end
    try:
        r1144 = ai == neg
        print 1144, r1144
    else:
        print 1144, "error", String(last_error()).split(":")[0]
    end
    try:
        r1145 = ai != neg
        print 1145, r1145
    else:
        print 1145, "error", String(last_error()).split(":")[0]
    end
    try:
        r1146 = ai > neg
        print 1146, r1146
    else:
        print 1146, "error", String(last_error()).split(":")[0]
    end
    try:
        r1147 = ai >= neg
        print 1147, r1147
    else:
        print 1147, "error", String(last_error()).split(":")[0]
    end
    try:
        r1148 = ai < fl
        print 1148, r1148
    else:
        print 1148, "error", String(last_error()).split(":")[0]
    end
    try:
        r1149 = ai <= fl
        print 1149, r1149
    else:
        print 1149, "error", String(last_error()).split(":")[0]
    end
    try:
        r1150 = ai == fl
        print 1150, r1150
    else:
        print 1150, "error", String(last_error()).split(":")[0]
    end
    try:
        r1151 = ai != fl
        print 1151, r1151
    else:
        print 1151, "error", String(last_error()).split(":")[0]
    end
    try:
        r1152 = ai > fl
        print 1152, r1152
    else:
        print 1152, "error", String(last_error()).split(":")[0]
    end
    try:
        r1153 = ai >= fl
        print 1153, r1153
    else:
        print 1153, "error", String(last_error()).split(":")[0]
    end
    try:
        r1154 = ai < lst[0]
        print 1154, r1154
    else:
        print 1154, "error", String(last_error()).split(":")[0]
    end
    try:
        r1155 = ai <= lst[0]
        print 1155, r1155
    else:
        print 1155, "error", String(last_error()).split(":")[0]
    end
    try:
        r1156 = ai == lst[0]
        print 1156, r1156
    else:
        print 1156, "error", String(last_error()).split(":")[0]
    end
    try:
        r1157 = ai != lst[0]
        print 1157, r1157
    else:
        print 1157, "error", String(last_error()).split(":")[0]
    end
    try:
        r1158 = ai > lst[0]
        print 1158, r1158
    else:
        print 1158, "error", String(last_error()).split(":")[0]
    end
    try:
        r1159 = ai >= lst[0]
        print 1159, r1159
    else:
        print 1159, "error", String(last_error()).split(":")[0]
    end
    try:
        r1160 = ai < ab
        print 1160, r1160
    else:
        print 1160, "error", String(last_error()).split(":")[0]
    end
    try:
        r1161 = ai <= ab
        print 1161, r1161
    else:
        print 1161, "error", String(last_error()).split(":")[0]
    end
    try:
        r1162 = ai == ab
        print 1162, r1162
    else:
        print 1162, "error", String(last_error()).split(":")[0]
    end
    try:
        r1163 = ai != ab
        print 1163, r1163
    else:
        print 1163, "error", String(last_error()).split(":")[0]
    end
    try:
        r1164 = ai > ab
        print 1164, r1164
    else:
        print 1164, "error", String(last_error()).split(":")[0]
    end
    try:
        r1165 = ai >= ab
        print 1165, r1165
    else:
        print 1165, "error", String(last_error()).split(":")[0]
    end
    try:
        r1166 = big < it
        print 1166, r1166
    else:
        print 1166, "error", String(last_error()).split(":")[0]
    end
    try:
        r1167 = big <= it
        print 1167, r1167
    else:
        print 1167, "error", String(last_error()).split(":")[0]
    end
    try:
        r1168 = big == it
        print 1168, r1168
    else:
        print 1168, "error", String(last_error()).split(":")[0]
    end
    try:
        r1169 = big != it
        print 1169, r1169
    else:
        print 1169, "error", String(last_error()).split(":")[0]
    end
    try:
        r1170 = big > it
        print 1170, r1170
    else:
        print 1170, "error", String(last_error()).split(":")[0]
    end
    try:
        r1171 = big >= it
        print 1171, r1171
    else:
        print 1171, "error", String(last_error()).split(":")[0]
    end
    try:
        r1172 = big < 5
        print 1172, r1172
    else:
        print 1172, "error", String(last_error()).split(":")[0]
    end
    try:
        r1173 = big <= 5
        print 1173, r1173
    else:
        print 1173, "error", String(last_error()).split(":")[0]
    end
    try:
        r1174 = big == 5
        print 1174, r1174
    else:
        print 1174, "error", String(last_error()).split(":")[0]
    end
    try:
        r1175 = big != 5
        print 1175, r1175
    else:
        print 1175, "error", String(last_error()).split(":")[0]
    end
    try:
        r1176 = big > 5
        print 1176, r1176
    else:
        print 1176, "error", String(last_error()).split(":")[0]
    end
    try:
        r1177 = big >= 5
        print 1177, r1177
    else:
        print 1177, "error", String(last_error()).split(":")[0]
    end
    try:
        r1178 = big < neg
        print 1178, r1178
    else:
        print 1178, "error", String(last_error()).split(":")[0]
    end
    try:
        r1179 = big <= neg
        print 1179, r1179
    else:
        print 1179, "error", String(last_error()).split(":")[0]
    end
    try:
        r1180 = big == neg
        print 1180, r1180
    else:
        print 1180, "error", String(last_error()).split(":")[0]
    end
    try:
        r1181 = big != neg
        print 1181, r1181
    else:
        print 1181, "error", String(last_error()).split(":")[0]
    end
    try:
        r1182 = big > neg
        print 1182, r1182
    else:
        print 1182, "error", String(last_error()).split(":")[0]
    end
    try:
        r1183 = big >= neg
        print 1183, r1183
    else:
        print 1183, "error", String(last_error()).split(":")[0]
    end
    try:
        r1184 = big < fl
        print 1184, r1184
    else:
        print 1184, "error", String(last_error()).split(":")[0]
    end
    try:
        r1185 = big <= fl
        print 1185, r1185
    else:
        print 1185, "error", String(last_error()).split(":")[0]
    end
    try:
        r1186 = big == fl
        print 1186, r1186
    else:
        print 1186, "error", String(last_error()).split(":")[0]
    end
    try:
        r1187 = big != fl
        print 1187, r1187
    else:
        print 1187, "error", String(last_error()).split(":")[0]
    end
    try:
        r1188 = big > fl
        print 1188, r1188
    else:
        print 1188, "error", String(last_error()).split(":")[0]
    end
    try:
        r1189 = big >= fl
        print 1189, r1189
    else:
        print 1189, "error", String(last_error()).split(":")[0]
    end
    try:
        r1190 = big < lst[0]
        print 1190, r1190
    else:
        print 1190, "error", String(last_error()).split(":")[0]
    end
    try:
        r1191 = big <= lst[0]
        print 1191, r1191
    else:
        print 1191, "error", String(last_error()).split(":")[0]
    end
    try:
        r1192 = big == lst[0]
        print 1192, r1192
    else:
        print 1192, "error", String(last_error()).split(":")[0]
    end
    try:
        r1193 = big != lst[0]
        print 1193, r1193
    else:
        print 1193, "error", String(last_error()).split(":")[0]
    end
    try:
        r1194 = big > lst[0]
        print 1194, r1194
    else:
        print 1194, "error", String(last_error()).split(":")[0]
    end
    try:
        r1195 = big >= lst[0]
        print 1195, r1195
    else:
        print 1195, "error", String(last_error()).split(":")[0]
    end
    try:
        r1196 = big < ab
        print 1196, r1196
    else:
        print 1196, "error", String(last_error()).split(":")[0]
    end
    try:
        r1197 = big <= ab
        print 1197, r1197
    else:
        print 1197, "error", String(last_error()).split(":")[0]
    end
    try:
        r1198 = big == ab
        print 1198, r1198
    else:
        print 1198, "error", String(last_error()).split(":")[0]
    end
    try:
        r1199 = big != ab
        print 1199, r1199
    else:
        print 1199, "error", String(last_error()).split(":")[0]
    end
    try:
        r1200 = big > ab
        print 1200, r1200
    else:
        print 1200, "error", String(last_error()).split(":")[0]
    end
end
function drive12(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r1201 = big >= ab
        print 1201, r1201
    else:
        print 1201, "error", String(last_error()).split(":")[0]
    end
    try:
        r1202 = neg < it
        print 1202, r1202
    else:
        print 1202, "error", String(last_error()).split(":")[0]
    end
    try:
        r1203 = neg <= it
        print 1203, r1203
    else:
        print 1203, "error", String(last_error()).split(":")[0]
    end
    try:
        r1204 = neg == it
        print 1204, r1204
    else:
        print 1204, "error", String(last_error()).split(":")[0]
    end
    try:
        r1205 = neg != it
        print 1205, r1205
    else:
        print 1205, "error", String(last_error()).split(":")[0]
    end
    try:
        r1206 = neg > it
        print 1206, r1206
    else:
        print 1206, "error", String(last_error()).split(":")[0]
    end
    try:
        r1207 = neg >= it
        print 1207, r1207
    else:
        print 1207, "error", String(last_error()).split(":")[0]
    end
    try:
        r1208 = neg < 5
        print 1208, r1208
    else:
        print 1208, "error", String(last_error()).split(":")[0]
    end
    try:
        r1209 = neg <= 5
        print 1209, r1209
    else:
        print 1209, "error", String(last_error()).split(":")[0]
    end
    try:
        r1210 = neg == 5
        print 1210, r1210
    else:
        print 1210, "error", String(last_error()).split(":")[0]
    end
    try:
        r1211 = neg != 5
        print 1211, r1211
    else:
        print 1211, "error", String(last_error()).split(":")[0]
    end
    try:
        r1212 = neg > 5
        print 1212, r1212
    else:
        print 1212, "error", String(last_error()).split(":")[0]
    end
    try:
        r1213 = neg >= 5
        print 1213, r1213
    else:
        print 1213, "error", String(last_error()).split(":")[0]
    end
    try:
        r1214 = neg < neg
        print 1214, r1214
    else:
        print 1214, "error", String(last_error()).split(":")[0]
    end
    try:
        r1215 = neg <= neg
        print 1215, r1215
    else:
        print 1215, "error", String(last_error()).split(":")[0]
    end
    try:
        r1216 = neg == neg
        print 1216, r1216
    else:
        print 1216, "error", String(last_error()).split(":")[0]
    end
    try:
        r1217 = neg != neg
        print 1217, r1217
    else:
        print 1217, "error", String(last_error()).split(":")[0]
    end
    try:
        r1218 = neg > neg
        print 1218, r1218
    else:
        print 1218, "error", String(last_error()).split(":")[0]
    end
    try:
        r1219 = neg >= neg
        print 1219, r1219
    else:
        print 1219, "error", String(last_error()).split(":")[0]
    end
    try:
        r1220 = neg < fl
        print 1220, r1220
    else:
        print 1220, "error", String(last_error()).split(":")[0]
    end
    try:
        r1221 = neg <= fl
        print 1221, r1221
    else:
        print 1221, "error", String(last_error()).split(":")[0]
    end
    try:
        r1222 = neg == fl
        print 1222, r1222
    else:
        print 1222, "error", String(last_error()).split(":")[0]
    end
    try:
        r1223 = neg != fl
        print 1223, r1223
    else:
        print 1223, "error", String(last_error()).split(":")[0]
    end
    try:
        r1224 = neg > fl
        print 1224, r1224
    else:
        print 1224, "error", String(last_error()).split(":")[0]
    end
    try:
        r1225 = neg >= fl
        print 1225, r1225
    else:
        print 1225, "error", String(last_error()).split(":")[0]
    end
    try:
        r1226 = neg < lst[0]
        print 1226, r1226
    else:
        print 1226, "error", String(last_error()).split(":")[0]
    end
    try:
        r1227 = neg <= lst[0]
        print 1227, r1227
    else:
        print 1227, "error", String(last_error()).split(":")[0]
    end
    try:
        r1228 = neg == lst[0]
        print 1228, r1228
    else:
        print 1228, "error", String(last_error()).split(":")[0]
    end
    try:
        r1229 = neg != lst[0]
        print 1229, r1229
    else:
        print 1229, "error", String(last_error()).split(":")[0]
    end
    try:
        r1230 = neg > lst[0]
        print 1230, r1230
    else:
        print 1230, "error", String(last_error()).split(":")[0]
    end
    try:
        r1231 = neg >= lst[0]
        print 1231, r1231
    else:
        print 1231, "error", String(last_error()).split(":")[0]
    end
    try:
        r1232 = neg < ab
        print 1232, r1232
    else:
        print 1232, "error", String(last_error()).split(":")[0]
    end
    try:
        r1233 = neg <= ab
        print 1233, r1233
    else:
        print 1233, "error", String(last_error()).split(":")[0]
    end
    try:
        r1234 = neg == ab
        print 1234, r1234
    else:
        print 1234, "error", String(last_error()).split(":")[0]
    end
    try:
        r1235 = neg != ab
        print 1235, r1235
    else:
        print 1235, "error", String(last_error()).split(":")[0]
    end
    try:
        r1236 = neg > ab
        print 1236, r1236
    else:
        print 1236, "error", String(last_error()).split(":")[0]
    end
    try:
        r1237 = neg >= ab
        print 1237, r1237
    else:
        print 1237, "error", String(last_error()).split(":")[0]
    end
    try:
        r1238 = ab < it
        print 1238, r1238
    else:
        print 1238, "error", String(last_error()).split(":")[0]
    end
    try:
        r1239 = ab <= it
        print 1239, r1239
    else:
        print 1239, "error", String(last_error()).split(":")[0]
    end
    try:
        r1240 = ab == it
        print 1240, r1240
    else:
        print 1240, "error", String(last_error()).split(":")[0]
    end
    try:
        r1241 = ab != it
        print 1241, r1241
    else:
        print 1241, "error", String(last_error()).split(":")[0]
    end
    try:
        r1242 = ab > it
        print 1242, r1242
    else:
        print 1242, "error", String(last_error()).split(":")[0]
    end
    try:
        r1243 = ab >= it
        print 1243, r1243
    else:
        print 1243, "error", String(last_error()).split(":")[0]
    end
    try:
        r1244 = ab < 5
        print 1244, r1244
    else:
        print 1244, "error", String(last_error()).split(":")[0]
    end
    try:
        r1245 = ab <= 5
        print 1245, r1245
    else:
        print 1245, "error", String(last_error()).split(":")[0]
    end
    try:
        r1246 = ab == 5
        print 1246, r1246
    else:
        print 1246, "error", String(last_error()).split(":")[0]
    end
    try:
        r1247 = ab != 5
        print 1247, r1247
    else:
        print 1247, "error", String(last_error()).split(":")[0]
    end
    try:
        r1248 = ab > 5
        print 1248, r1248
    else:
        print 1248, "error", String(last_error()).split(":")[0]
    end
    try:
        r1249 = ab >= 5
        print 1249, r1249
    else:
        print 1249, "error", String(last_error()).split(":")[0]
    end
    try:
        r1250 = ab < neg
        print 1250, r1250
    else:
        print 1250, "error", String(last_error()).split(":")[0]
    end
    try:
        r1251 = ab <= neg
        print 1251, r1251
    else:
        print 1251, "error", String(last_error()).split(":")[0]
    end
    try:
        r1252 = ab == neg
        print 1252, r1252
    else:
        print 1252, "error", String(last_error()).split(":")[0]
    end
    try:
        r1253 = ab != neg
        print 1253, r1253
    else:
        print 1253, "error", String(last_error()).split(":")[0]
    end
    try:
        r1254 = ab > neg
        print 1254, r1254
    else:
        print 1254, "error", String(last_error()).split(":")[0]
    end
    try:
        r1255 = ab >= neg
        print 1255, r1255
    else:
        print 1255, "error", String(last_error()).split(":")[0]
    end
    try:
        r1256 = ab < fl
        print 1256, r1256
    else:
        print 1256, "error", String(last_error()).split(":")[0]
    end
    try:
        r1257 = ab <= fl
        print 1257, r1257
    else:
        print 1257, "error", String(last_error()).split(":")[0]
    end
    try:
        r1258 = ab == fl
        print 1258, r1258
    else:
        print 1258, "error", String(last_error()).split(":")[0]
    end
    try:
        r1259 = ab != fl
        print 1259, r1259
    else:
        print 1259, "error", String(last_error()).split(":")[0]
    end
    try:
        r1260 = ab > fl
        print 1260, r1260
    else:
        print 1260, "error", String(last_error()).split(":")[0]
    end
    try:
        r1261 = ab >= fl
        print 1261, r1261
    else:
        print 1261, "error", String(last_error()).split(":")[0]
    end
    try:
        r1262 = ab < lst[0]
        print 1262, r1262
    else:
        print 1262, "error", String(last_error()).split(":")[0]
    end
    try:
        r1263 = ab <= lst[0]
        print 1263, r1263
    else:
        print 1263, "error", String(last_error()).split(":")[0]
    end
    try:
        r1264 = ab == lst[0]
        print 1264, r1264
    else:
        print 1264, "error", String(last_error()).split(":")[0]
    end
    try:
        r1265 = ab != lst[0]
        print 1265, r1265
    else:
        print 1265, "error", String(last_error()).split(":")[0]
    end
    try:
        r1266 = ab > lst[0]
        print 1266, r1266
    else:
        print 1266, "error", String(last_error()).split(":")[0]
    end
    try:
        r1267 = ab >= lst[0]
        print 1267, r1267
    else:
        print 1267, "error", String(last_error()).split(":")[0]
    end
    try:
        r1268 = ab < ab
        print 1268, r1268
    else:
        print 1268, "error", String(last_error()).split(":")[0]
    end
    try:
        r1269 = ab <= ab
        print 1269, r1269
    else:
        print 1269, "error", String(last_error()).split(":")[0]
    end
    try:
        r1270 = ab == ab
        print 1270, r1270
    else:
        print 1270, "error", String(last_error()).split(":")[0]
    end
    try:
        r1271 = ab != ab
        print 1271, r1271
    else:
        print 1271, "error", String(last_error()).split(":")[0]
    end
    try:
        r1272 = ab > ab
        print 1272, r1272
    else:
        print 1272, "error", String(last_error()).split(":")[0]
    end
    try:
        r1273 = ab >= ab
        print 1273, r1273
    else:
        print 1273, "error", String(last_error()).split(":")[0]
    end
    try:
        r1274 = lst[1] < it
        print 1274, r1274
    else:
        print 1274, "error", String(last_error()).split(":")[0]
    end
    try:
        r1275 = lst[1] <= it
        print 1275, r1275
    else:
        print 1275, "error", String(last_error()).split(":")[0]
    end
    try:
        r1276 = lst[1] == it
        print 1276, r1276
    else:
        print 1276, "error", String(last_error()).split(":")[0]
    end
    try:
        r1277 = lst[1] != it
        print 1277, r1277
    else:
        print 1277, "error", String(last_error()).split(":")[0]
    end
    try:
        r1278 = lst[1] > it
        print 1278, r1278
    else:
        print 1278, "error", String(last_error()).split(":")[0]
    end
    try:
        r1279 = lst[1] >= it
        print 1279, r1279
    else:
        print 1279, "error", String(last_error()).split(":")[0]
    end
    try:
        r1280 = lst[1] < 5
        print 1280, r1280
    else:
        print 1280, "error", String(last_error()).split(":")[0]
    end
    try:
        r1281 = lst[1] <= 5
        print 1281, r1281
    else:
        print 1281, "error", String(last_error()).split(":")[0]
    end
    try:
        r1282 = lst[1] == 5
        print 1282, r1282
    else:
        print 1282, "error", String(last_error()).split(":")[0]
    end
    try:
        r1283 = lst[1] != 5
        print 1283, r1283
    else:
        print 1283, "error", String(last_error()).split(":")[0]
    end
    try:
        r1284 = lst[1] > 5
        print 1284, r1284
    else:
        print 1284, "error", String(last_error()).split(":")[0]
    end
    try:
        r1285 = lst[1] >= 5
        print 1285, r1285
    else:
        print 1285, "error", String(last_error()).split(":")[0]
    end
    try:
        r1286 = lst[1] < neg
        print 1286, r1286
    else:
        print 1286, "error", String(last_error()).split(":")[0]
    end
    try:
        r1287 = lst[1] <= neg
        print 1287, r1287
    else:
        print 1287, "error", String(last_error()).split(":")[0]
    end
    try:
        r1288 = lst[1] == neg
        print 1288, r1288
    else:
        print 1288, "error", String(last_error()).split(":")[0]
    end
    try:
        r1289 = lst[1] != neg
        print 1289, r1289
    else:
        print 1289, "error", String(last_error()).split(":")[0]
    end
    try:
        r1290 = lst[1] > neg
        print 1290, r1290
    else:
        print 1290, "error", String(last_error()).split(":")[0]
    end
    try:
        r1291 = lst[1] >= neg
        print 1291, r1291
    else:
        print 1291, "error", String(last_error()).split(":")[0]
    end
    try:
        r1292 = lst[1] < fl
        print 1292, r1292
    else:
        print 1292, "error", String(last_error()).split(":")[0]
    end
    try:
        r1293 = lst[1] <= fl
        print 1293, r1293
    else:
        print 1293, "error", String(last_error()).split(":")[0]
    end
    try:
        r1294 = lst[1] == fl
        print 1294, r1294
    else:
        print 1294, "error", String(last_error()).split(":")[0]
    end
    try:
        r1295 = lst[1] != fl
        print 1295, r1295
    else:
        print 1295, "error", String(last_error()).split(":")[0]
    end
    try:
        r1296 = lst[1] > fl
        print 1296, r1296
    else:
        print 1296, "error", String(last_error()).split(":")[0]
    end
    try:
        r1297 = lst[1] >= fl
        print 1297, r1297
    else:
        print 1297, "error", String(last_error()).split(":")[0]
    end
    try:
        r1298 = lst[1] < lst[0]
        print 1298, r1298
    else:
        print 1298, "error", String(last_error()).split(":")[0]
    end
    try:
        r1299 = lst[1] <= lst[0]
        print 1299, r1299
    else:
        print 1299, "error", String(last_error()).split(":")[0]
    end
    try:
        r1300 = lst[1] == lst[0]
        print 1300, r1300
    else:
        print 1300, "error", String(last_error()).split(":")[0]
    end
end
function drive13(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r1301 = lst[1] != lst[0]
        print 1301, r1301
    else:
        print 1301, "error", String(last_error()).split(":")[0]
    end
    try:
        r1302 = lst[1] > lst[0]
        print 1302, r1302
    else:
        print 1302, "error", String(last_error()).split(":")[0]
    end
    try:
        r1303 = lst[1] >= lst[0]
        print 1303, r1303
    else:
        print 1303, "error", String(last_error()).split(":")[0]
    end
    try:
        r1304 = lst[1] < ab
        print 1304, r1304
    else:
        print 1304, "error", String(last_error()).split(":")[0]
    end
    try:
        r1305 = lst[1] <= ab
        print 1305, r1305
    else:
        print 1305, "error", String(last_error()).split(":")[0]
    end
    try:
        r1306 = lst[1] == ab
        print 1306, r1306
    else:
        print 1306, "error", String(last_error()).split(":")[0]
    end
    try:
        r1307 = lst[1] != ab
        print 1307, r1307
    else:
        print 1307, "error", String(last_error()).split(":")[0]
    end
    try:
        r1308 = lst[1] > ab
        print 1308, r1308
    else:
        print 1308, "error", String(last_error()).split(":")[0]
    end
    try:
        r1309 = lst[1] >= ab
        print 1309, r1309
    else:
        print 1309, "error", String(last_error()).split(":")[0]
    end
    try:
        r1310 = fl < it
        print 1310, r1310
    else:
        print 1310, "error", String(last_error()).split(":")[0]
    end
    try:
        r1311 = fl <= it
        print 1311, r1311
    else:
        print 1311, "error", String(last_error()).split(":")[0]
    end
    try:
        r1312 = fl == it
        print 1312, r1312
    else:
        print 1312, "error", String(last_error()).split(":")[0]
    end
    try:
        r1313 = fl != it
        print 1313, r1313
    else:
        print 1313, "error", String(last_error()).split(":")[0]
    end
    try:
        r1314 = fl > it
        print 1314, r1314
    else:
        print 1314, "error", String(last_error()).split(":")[0]
    end
    try:
        r1315 = fl >= it
        print 1315, r1315
    else:
        print 1315, "error", String(last_error()).split(":")[0]
    end
    try:
        r1316 = fl < 5
        print 1316, r1316
    else:
        print 1316, "error", String(last_error()).split(":")[0]
    end
    try:
        r1317 = fl <= 5
        print 1317, r1317
    else:
        print 1317, "error", String(last_error()).split(":")[0]
    end
    try:
        r1318 = fl == 5
        print 1318, r1318
    else:
        print 1318, "error", String(last_error()).split(":")[0]
    end
    try:
        r1319 = fl != 5
        print 1319, r1319
    else:
        print 1319, "error", String(last_error()).split(":")[0]
    end
    try:
        r1320 = fl > 5
        print 1320, r1320
    else:
        print 1320, "error", String(last_error()).split(":")[0]
    end
    try:
        r1321 = fl >= 5
        print 1321, r1321
    else:
        print 1321, "error", String(last_error()).split(":")[0]
    end
    try:
        r1322 = fl < neg
        print 1322, r1322
    else:
        print 1322, "error", String(last_error()).split(":")[0]
    end
    try:
        r1323 = fl <= neg
        print 1323, r1323
    else:
        print 1323, "error", String(last_error()).split(":")[0]
    end
    try:
        r1324 = fl == neg
        print 1324, r1324
    else:
        print 1324, "error", String(last_error()).split(":")[0]
    end
    try:
        r1325 = fl != neg
        print 1325, r1325
    else:
        print 1325, "error", String(last_error()).split(":")[0]
    end
    try:
        r1326 = fl > neg
        print 1326, r1326
    else:
        print 1326, "error", String(last_error()).split(":")[0]
    end
    try:
        r1327 = fl >= neg
        print 1327, r1327
    else:
        print 1327, "error", String(last_error()).split(":")[0]
    end
    try:
        r1328 = fl < fl
        print 1328, r1328
    else:
        print 1328, "error", String(last_error()).split(":")[0]
    end
    try:
        r1329 = fl <= fl
        print 1329, r1329
    else:
        print 1329, "error", String(last_error()).split(":")[0]
    end
    try:
        r1330 = fl == fl
        print 1330, r1330
    else:
        print 1330, "error", String(last_error()).split(":")[0]
    end
    try:
        r1331 = fl != fl
        print 1331, r1331
    else:
        print 1331, "error", String(last_error()).split(":")[0]
    end
    try:
        r1332 = fl > fl
        print 1332, r1332
    else:
        print 1332, "error", String(last_error()).split(":")[0]
    end
    try:
        r1333 = fl >= fl
        print 1333, r1333
    else:
        print 1333, "error", String(last_error()).split(":")[0]
    end
    try:
        r1334 = fl < lst[0]
        print 1334, r1334
    else:
        print 1334, "error", String(last_error()).split(":")[0]
    end
    try:
        r1335 = fl <= lst[0]
        print 1335, r1335
    else:
        print 1335, "error", String(last_error()).split(":")[0]
    end
    try:
        r1336 = fl == lst[0]
        print 1336, r1336
    else:
        print 1336, "error", String(last_error()).split(":")[0]
    end
    try:
        r1337 = fl != lst[0]
        print 1337, r1337
    else:
        print 1337, "error", String(last_error()).split(":")[0]
    end
    try:
        r1338 = fl > lst[0]
        print 1338, r1338
    else:
        print 1338, "error", String(last_error()).split(":")[0]
    end
    try:
        r1339 = fl >= lst[0]
        print 1339, r1339
    else:
        print 1339, "error", String(last_error()).split(":")[0]
    end
    try:
        r1340 = fl < ab
        print 1340, r1340
    else:
        print 1340, "error", String(last_error()).split(":")[0]
    end
    try:
        r1341 = fl <= ab
        print 1341, r1341
    else:
        print 1341, "error", String(last_error()).split(":")[0]
    end
    try:
        r1342 = fl == ab
        print 1342, r1342
    else:
        print 1342, "error", String(last_error()).split(":")[0]
    end
    try:
        r1343 = fl != ab
        print 1343, r1343
    else:
        print 1343, "error", String(last_error()).split(":")[0]
    end
    try:
        r1344 = fl > ab
        print 1344, r1344
    else:
        print 1344, "error", String(last_error()).split(":")[0]
    end
    try:
        r1345 = fl >= ab
        print 1345, r1345
    else:
        print 1345, "error", String(last_error()).split(":")[0]
    end
    try:
        r1346 = lst[0] < it
        print 1346, r1346
    else:
        print 1346, "error", String(last_error()).split(":")[0]
    end
    try:
        r1347 = lst[0] <= it
        print 1347, r1347
    else:
        print 1347, "error", String(last_error()).split(":")[0]
    end
    try:
        r1348 = lst[0] == it
        print 1348, r1348
    else:
        print 1348, "error", String(last_error()).split(":")[0]
    end
    try:
        r1349 = lst[0] != it
        print 1349, r1349
    else:
        print 1349, "error", String(last_error()).split(":")[0]
    end
    try:
        r1350 = lst[0] > it
        print 1350, r1350
    else:
        print 1350, "error", String(last_error()).split(":")[0]
    end
    try:
        r1351 = lst[0] >= it
        print 1351, r1351
    else:
        print 1351, "error", String(last_error()).split(":")[0]
    end
    try:
        r1352 = lst[0] < 5
        print 1352, r1352
    else:
        print 1352, "error", String(last_error()).split(":")[0]
    end
    try:
        r1353 = lst[0] <= 5
        print 1353, r1353
    else:
        print 1353, "error", String(last_error()).split(":")[0]
    end
    try:
        r1354 = lst[0] == 5
        print 1354, r1354
    else:
        print 1354, "error", String(last_error()).split(":")[0]
    end
    try:
        r1355 = lst[0] != 5
        print 1355, r1355
    else:
        print 1355, "error", String(last_error()).split(":")[0]
    end
    try:
        r1356 = lst[0] > 5
        print 1356, r1356
    else:
        print 1356, "error", String(last_error()).split(":")[0]
    end
    try:
        r1357 = lst[0] >= 5
        print 1357, r1357
    else:
        print 1357, "error", String(last_error()).split(":")[0]
    end
    try:
        r1358 = lst[0] < neg
        print 1358, r1358
    else:
        print 1358, "error", String(last_error()).split(":")[0]
    end
    try:
        r1359 = lst[0] <= neg
        print 1359, r1359
    else:
        print 1359, "error", String(last_error()).split(":")[0]
    end
    try:
        r1360 = lst[0] == neg
        print 1360, r1360
    else:
        print 1360, "error", String(last_error()).split(":")[0]
    end
    try:
        r1361 = lst[0] != neg
        print 1361, r1361
    else:
        print 1361, "error", String(last_error()).split(":")[0]
    end
    try:
        r1362 = lst[0] > neg
        print 1362, r1362
    else:
        print 1362, "error", String(last_error()).split(":")[0]
    end
    try:
        r1363 = lst[0] >= neg
        print 1363, r1363
    else:
        print 1363, "error", String(last_error()).split(":")[0]
    end
    try:
        r1364 = lst[0] < fl
        print 1364, r1364
    else:
        print 1364, "error", String(last_error()).split(":")[0]
    end
    try:
        r1365 = lst[0] <= fl
        print 1365, r1365
    else:
        print 1365, "error", String(last_error()).split(":")[0]
    end
    try:
        r1366 = lst[0] == fl
        print 1366, r1366
    else:
        print 1366, "error", String(last_error()).split(":")[0]
    end
    try:
        r1367 = lst[0] != fl
        print 1367, r1367
    else:
        print 1367, "error", String(last_error()).split(":")[0]
    end
    try:
        r1368 = lst[0] > fl
        print 1368, r1368
    else:
        print 1368, "error", String(last_error()).split(":")[0]
    end
    try:
        r1369 = lst[0] >= fl
        print 1369, r1369
    else:
        print 1369, "error", String(last_error()).split(":")[0]
    end
    try:
        r1370 = lst[0] < lst[0]
        print 1370, r1370
    else:
        print 1370, "error", String(last_error()).split(":")[0]
    end
    try:
        r1371 = lst[0] <= lst[0]
        print 1371, r1371
    else:
        print 1371, "error", String(last_error()).split(":")[0]
    end
    try:
        r1372 = lst[0] == lst[0]
        print 1372, r1372
    else:
        print 1372, "error", String(last_error()).split(":")[0]
    end
    try:
        r1373 = lst[0] != lst[0]
        print 1373, r1373
    else:
        print 1373, "error", String(last_error()).split(":")[0]
    end
    try:
        r1374 = lst[0] > lst[0]
        print 1374, r1374
    else:
        print 1374, "error", String(last_error()).split(":")[0]
    end
    try:
        r1375 = lst[0] >= lst[0]
        print 1375, r1375
    else:
        print 1375, "error", String(last_error()).split(":")[0]
    end
    try:
        r1376 = lst[0] < ab
        print 1376, r1376
    else:
        print 1376, "error", String(last_error()).split(":")[0]
    end
    try:
        r1377 = lst[0] <= ab
        print 1377, r1377
    else:
        print 1377, "error", String(last_error()).split(":")[0]
    end
    try:
        r1378 = lst[0] == ab
        print 1378, r1378
    else:
        print 1378, "error", String(last_error()).split(":")[0]
    end
    try:
        r1379 = lst[0] != ab
        print 1379, r1379
    else:
        print 1379, "error", String(last_error()).split(":")[0]
    end
    try:
        r1380 = lst[0] > ab
        print 1380, r1380
    else:
        print 1380, "error", String(last_error()).split(":")[0]
    end
    try:
        r1381 = lst[0] >= ab
        print 1381, r1381
    else:
        print 1381, "error", String(last_error()).split(":")[0]
    end
    try:
        r1382 = st
        print 1382, r1382
    else:
        print 1382, "error", String(last_error()).split(":")[0]
    end
    try:
        r1383 = as_
        print 1383, r1383
    else:
        print 1383, "error", String(last_error()).split(":")[0]
    end
    try:
        r1384 = d["s"]
        print 1384, r1384
    else:
        print 1384, "error", String(last_error()).split(":")[0]
    end
    try:
        r1385 = obj.s
        print 1385, r1385
    else:
        print 1385, "error", String(last_error()).split(":")[0]
    end
    try:
        r1386 = tp[1]
        print 1386, r1386
    else:
        print 1386, "error", String(last_error()).split(":")[0]
    end
    try:
        r1387 = String(it)
        print 1387, r1387
    else:
        print 1387, "error", String(last_error()).split(":")[0]
    end
    try:
        r1388 = String(fl)
        print 1388, r1388
    else:
        print 1388, "error", String(last_error()).split(":")[0]
    end
    try:
        r1389 = st[0]
        print 1389, r1389
    else:
        print 1389, "error", String(last_error()).split(":")[0]
    end
    try:
        r1390 = st[-1]
        print 1390, r1390
    else:
        print 1390, "error", String(last_error()).split(":")[0]
    end
    try:
        r1391 = st[2:5]
        print 1391, r1391
    else:
        print 1391, "error", String(last_error()).split(":")[0]
    end
    try:
        r1392 = st[::-1]
        print 1392, r1392
    else:
        print 1392, "error", String(last_error()).split(":")[0]
    end
    try:
        r1393 = st + as_
        print 1393, r1393
    else:
        print 1393, "error", String(last_error()).split(":")[0]
    end
    try:
        r1394 = as_ * 3
        print 1394, r1394
    else:
        print 1394, "error", String(last_error()).split(":")[0]
    end
    try:
        r1395 = 3 * as_
        print 1395, r1395
    else:
        print 1395, "error", String(last_error()).split(":")[0]
    end
    try:
        r1396 = st.upper()
        print 1396, r1396
    else:
        print 1396, "error", String(last_error()).split(":")[0]
    end
    try:
        r1397 = st.lower()
        print 1397, r1397
    else:
        print 1397, "error", String(last_error()).split(":")[0]
    end
    try:
        r1398 = st.split(" ")
        print 1398, r1398
    else:
        print 1398, "error", String(last_error()).split(":")[0]
    end
    try:
        r1399 = "-".join(["a", as_])
        print 1399, r1399
    else:
        print 1399, "error", String(last_error()).split(":")[0]
    end
    try:
        r1400 = st.replace("ů", "u")
        print 1400, r1400
    else:
        print 1400, "error", String(last_error()).split(":")[0]
    end
end
function drive14(ai, ab, as_):
    it = 6
    fl = 2.75
    big = 9223372036854775000
    neg = -17
    st = "Žluťoučký kůň"
    lst = [1.5, 9, "x", (1, 2)]
    d = {"n": 12, "s": "abc", 3: [4, 5]}
    obj = Box(1.25, 5, "ob")
    tp = (3, "q", 2.5)
    try:
        r1401 = st.find("kůň")
        print 1401, r1401
    else:
        print 1401, "error", String(last_error()).split(":")[0]
    end
    try:
        r1402 = st.startswith("Ž")
        print 1402, r1402
    else:
        print 1402, "error", String(last_error()).split(":")[0]
    end
    try:
        r1403 = len(st)
        print 1403, r1403
    else:
        print 1403, "error", String(last_error()).split(":")[0]
    end
    try:
        r1404 = "ků" in st
        print 1404, r1404
    else:
        print 1404, "error", String(last_error()).split(":")[0]
    end
    try:
        r1405 = as_ == "hi"
        print 1405, r1405
    else:
        print 1405, "error", String(last_error()).split(":")[0]
    end
    try:
        r1406 = as_ < "zz"
        print 1406, r1406
    else:
        print 1406, "error", String(last_error()).split(":")[0]
    end
    try:
        r1407 = st.strip()
        print 1407, r1407
    else:
        print 1407, "error", String(last_error()).split(":")[0]
    end
    try:
        r1408 = chr(ord("a") + it)
        print 1408, r1408
    else:
        print 1408, "error", String(last_error()).split(":")[0]
    end
    try:
        r1409 = st.count("o")
        print 1409, r1409
    else:
        print 1409, "error", String(last_error()).split(":")[0]
    end
    try:
        r1410 = String(lst)
        print 1410, r1410
    else:
        print 1410, "error", String(last_error()).split(":")[0]
    end
    try:
        r1411 = String(d)
        print 1411, r1411
    else:
        print 1411, "error", String(last_error()).split(":")[0]
    end
    try:
        r1412 = String(tp)
        print 1412, r1412
    else:
        print 1412, "error", String(last_error()).split(":")[0]
    end
    try:
        r1413 = String(None)
        print 1413, r1413
    else:
        print 1413, "error", String(last_error()).split(":")[0]
    end
    try:
        r1414 = String(ab)
        print 1414, r1414
    else:
        print 1414, "error", String(last_error()).split(":")[0]
    end
    s1415 = ""
    s1415 = st
    s1415 += "!"
    print 1415, s1415, len(s1415)
    s1416 = ""
    s1416 = as_
    s1416 += "!"
    print 1416, s1416, len(s1416)
    s1417 = ""
    s1417 = d["s"]
    s1417 += "!"
    print 1417, s1417, len(s1417)
    s1418 = ""
    s1418 = obj.s
    s1418 += "!"
    print 1418, s1418, len(s1418)
    s1419 = ""
    s1419 = tp[1]
    s1419 += "!"
    print 1419, s1419, len(s1419)
    s1420 = ""
    s1420 = String(it)
    s1420 += "!"
    print 1420, s1420, len(s1420)
    s1421 = ""
    s1421 = String(fl)
    s1421 += "!"
    print 1421, s1421, len(s1421)
    try:
        r1422 = lst
        print 1422, r1422
    else:
        print 1422, "error", String(last_error()).split(":")[0]
    end
    try:
        r1423 = lst[0]
        print 1423, r1423
    else:
        print 1423, "error", String(last_error()).split(":")[0]
    end
    try:
        r1424 = lst[-1]
        print 1424, r1424
    else:
        print 1424, "error", String(last_error()).split(":")[0]
    end
    try:
        r1425 = lst[1:3]
        print 1425, r1425
    else:
        print 1425, "error", String(last_error()).split(":")[0]
    end
    try:
        r1426 = lst + [ai]
        print 1426, r1426
    else:
        print 1426, "error", String(last_error()).split(":")[0]
    end
    try:
        r1427 = [ai] * 3
        print 1427, r1427
    else:
        print 1427, "error", String(last_error()).split(":")[0]
    end
    try:
        r1428 = len(lst)
        print 1428, r1428
    else:
        print 1428, "error", String(last_error()).split(":")[0]
    end
    try:
        r1429 = 9 in lst
        print 1429, r1429
    else:
        print 1429, "error", String(last_error()).split(":")[0]
    end
    try:
        r1430 = "x" in lst
        print 1430, r1430
    else:
        print 1430, "error", String(last_error()).split(":")[0]
    end
    try:
        r1431 = (1, 2) in lst
        print 1431, r1431
    else:
        print 1431, "error", String(last_error()).split(":")[0]
    end
    try:
        r1432 = d[3]
        print 1432, r1432
    else:
        print 1432, "error", String(last_error()).split(":")[0]
    end
    try:
        r1433 = d.get("zz", ai)
        print 1433, r1433
    else:
        print 1433, "error", String(last_error()).split(":")[0]
    end
    try:
        r1434 = "n" in d
        print 1434, r1434
    else:
        print 1434, "error", String(last_error()).split(":")[0]
    end
    try:
        r1435 = list(d.keys())
        print 1435, r1435
    else:
        print 1435, "error", String(last_error()).split(":")[0]
    end
    try:
        r1436 = sorted([ai, it, neg])
        print 1436, r1436
    else:
        print 1436, "error", String(last_error()).split(":")[0]
    end
    try:
        r1437 = sorted(["b", as_, "a"])
        print 1437, r1437
    else:
        print 1437, "error", String(last_error()).split(":")[0]
    end
    try:
        r1438 = tp + (ai,)
        print 1438, r1438
    else:
        print 1438, "error", String(last_error()).split(":")[0]
    end
    try:
        r1439 = tp[0] * ai
        print 1439, r1439
    else:
        print 1439, "error", String(last_error()).split(":")[0]
    end
    try:
        r1440 = [x * 2 for x in [ai, it]]
        print 1440, r1440
    else:
        print 1440, "error", String(last_error()).split(":")[0]
    end
    try:
        r1441 = {k: ai for k in ["a", "b"]}
        print 1441, r1441
    else:
        print 1441, "error", String(last_error()).split(":")[0]
    end
    try:
        r1442 = sum([ai, it, neg])
        print 1442, r1442
    else:
        print 1442, "error", String(last_error()).split(":")[0]
    end
    try:
        r1443 = sum([fl, ai])
        print 1443, r1443
    else:
        print 1443, "error", String(last_error()).split(":")[0]
    end
    try:
        r1444 = min([ai, neg])
        print 1444, r1444
    else:
        print 1444, "error", String(last_error()).split(":")[0]
    end
    try:
        r1445 = max(lst[1], ai)
        print 1445, r1445
    else:
        print 1445, "error", String(last_error()).split(":")[0]
    end
    try:
        r1446 = lst.index(9)
        print 1446, r1446
    else:
        print 1446, "error", String(last_error()).split(":")[0]
    end
    try:
        r1447 = len(d)
        print 1447, r1447
    else:
        print 1447, "error", String(last_error()).split(":")[0]
    end
    try:
        r1448 = []
        print 1448, r1448
    else:
        print 1448, "error", String(last_error()).split(":")[0]
    end
    try:
        r1449 = {}
        print 1449, r1449
    else:
        print 1449, "error", String(last_error()).split(":")[0]
    end
    try:
        r1450 = dedup([ai, ai, it])
        print 1450, r1450
    else:
        print 1450, "error", String(last_error()).split(":")[0]
    end
    try:
        r1451 = set([ai, ai]) == set([ai])
        print 1451, r1451
    else:
        print 1451, "error", String(last_error()).split(":")[0]
    end
    ll = []
    for i in range(5):
        ll.append(i * ai)
    end
    ll[2] = ll[1] + ll[3]
    del(ll[0])
    print "list", ll, len(ll)
    dd = {}
    for i in range(6):
        dd[String(i)] = i * i
    end
    del(dd["2"])
    dd["x"] = dd["5"] - ai
    print "dict", dd, len(dd)
    total = 0
    for v in [ai, it, neg]:
        total += v
    end
    print "loop", total
    acc = ""
    for ch in as_:
        acc = ch + acc
    end
    print "rev", acc
    flag = ab and ai > 3
    flag = flag or neg > 0
    print "bool", flag, not flag, ab and "y", ab or 0
end
call drive0(5, True, "hi")
call drive1(5, True, "hi")
call drive2(5, True, "hi")
call drive3(5, True, "hi")
call drive4(5, True, "hi")
call drive5(5, True, "hi")
call drive6(5, True, "hi")
call drive7(5, True, "hi")
call drive8(5, True, "hi")
call drive9(5, True, "hi")
call drive10(5, True, "hi")
call drive11(5, True, "hi")
call drive12(5, True, "hi")
call drive13(5, True, "hi")
call drive14(5, True, "hi")
