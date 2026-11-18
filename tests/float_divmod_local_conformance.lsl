# Float z % a // do lokální proměnné (0.10.11-0.10.12 vracely adresu
# objektu převedenou na Float). Očekávaný výstup vytvořil překladač 0.10.10.
function drive(af, ai, ab):
    fl = Float(7.25)
    it = 7
    ng = -2.5
    x1 = 0.5
    x1 = fl % fl
    print "fl % fl", x1
    x2 = 0.5
    x2 = fl % it
    print "fl % it", x2
    x3 = 0.5
    x3 = fl % af
    print "fl % af", x3
    x4 = 0.5
    x4 = fl % ai
    print "fl % ai", x4
    x5 = 0.5
    x5 = fl % 2.5
    print "fl % 2.5", x5
    x6 = 0.5
    x6 = fl % 3
    print "fl % 3", x6
    x7 = 0.5
    x7 = fl % ab
    print "fl % ab", x7
    x8 = 0.5
    x8 = fl % ng
    print "fl % ng", x8
    x9 = 0.5
    x9 = it % fl
    print "it % fl", x9
    x10 = 0.5
    x10 = it % it
    print "it % it", x10
    x11 = 0.5
    x11 = it % af
    print "it % af", x11
    x12 = 0.5
    x12 = it % ai
    print "it % ai", x12
    x13 = 0.5
    x13 = it % 2.5
    print "it % 2.5", x13
    x14 = 0.5
    x14 = it % 3
    print "it % 3", x14
    x15 = 0.5
    x15 = it % ab
    print "it % ab", x15
    x16 = 0.5
    x16 = it % ng
    print "it % ng", x16
    x17 = 0.5
    x17 = af % fl
    print "af % fl", x17
    x18 = 0.5
    x18 = af % it
    print "af % it", x18
    x19 = 0.5
    x19 = af % af
    print "af % af", x19
    x20 = 0.5
    x20 = af % ai
    print "af % ai", x20
    x21 = 0.5
    x21 = af % 2.5
    print "af % 2.5", x21
    x22 = 0.5
    x22 = af % 3
    print "af % 3", x22
    x23 = 0.5
    x23 = af % ab
    print "af % ab", x23
    x24 = 0.5
    x24 = af % ng
    print "af % ng", x24
    x25 = 0.5
    x25 = ai % fl
    print "ai % fl", x25
    x26 = 0.5
    x26 = ai % it
    print "ai % it", x26
    x27 = 0.5
    x27 = ai % af
    print "ai % af", x27
    x28 = 0.5
    x28 = ai % ai
    print "ai % ai", x28
    x29 = 0.5
    x29 = ai % 2.5
    print "ai % 2.5", x29
    x30 = 0.5
    x30 = ai % 3
    print "ai % 3", x30
    x31 = 0.5
    x31 = ai % ab
    print "ai % ab", x31
    x32 = 0.5
    x32 = ai % ng
    print "ai % ng", x32
    x33 = 0.5
    x33 = 2.5 % fl
    print "2.5 % fl", x33
    x34 = 0.5
    x34 = 2.5 % it
    print "2.5 % it", x34
    x35 = 0.5
    x35 = 2.5 % af
    print "2.5 % af", x35
    x36 = 0.5
    x36 = 2.5 % ai
    print "2.5 % ai", x36
    x37 = 0.5
    x37 = 2.5 % ab
    print "2.5 % ab", x37
    x38 = 0.5
    x38 = 2.5 % ng
    print "2.5 % ng", x38
    x39 = 0.5
    x39 = 3 % fl
    print "3 % fl", x39
    x40 = 0.5
    x40 = 3 % it
    print "3 % it", x40
    x41 = 0.5
    x41 = 3 % af
    print "3 % af", x41
    x42 = 0.5
    x42 = 3 % ai
    print "3 % ai", x42
    x43 = 0.5
    x43 = 3 % ab
    print "3 % ab", x43
    x44 = 0.5
    x44 = 3 % ng
    print "3 % ng", x44
    x45 = 0.5
    x45 = ab % fl
    print "ab % fl", x45
    x46 = 0.5
    x46 = ab % it
    print "ab % it", x46
    x47 = 0.5
    x47 = ab % af
    print "ab % af", x47
    x48 = 0.5
    x48 = ab % ai
    print "ab % ai", x48
    x49 = 0.5
    x49 = ab % 2.5
    print "ab % 2.5", x49
    x50 = 0.5
    x50 = ab % 3
    print "ab % 3", x50
    x51 = 0.5
    x51 = ab % ab
    print "ab % ab", x51
    x52 = 0.5
    x52 = ab % ng
    print "ab % ng", x52
    x53 = 0.5
    x53 = ng % fl
    print "ng % fl", x53
    x54 = 0.5
    x54 = ng % it
    print "ng % it", x54
    x55 = 0.5
    x55 = ng % af
    print "ng % af", x55
    x56 = 0.5
    x56 = ng % ai
    print "ng % ai", x56
    x57 = 0.5
    x57 = ng % 2.5
    print "ng % 2.5", x57
    x58 = 0.5
    x58 = ng % 3
    print "ng % 3", x58
    x59 = 0.5
    x59 = ng % ab
    print "ng % ab", x59
    x60 = 0.5
    x60 = ng % ng
    print "ng % ng", x60
    x61 = 0.5
    x61 = fl // fl
    print "fl // fl", x61
    x62 = 0.5
    x62 = fl // it
    print "fl // it", x62
    x63 = 0.5
    x63 = fl // af
    print "fl // af", x63
    x64 = 0.5
    x64 = fl // ai
    print "fl // ai", x64
    x65 = 0.5
    x65 = fl // 2.5
    print "fl // 2.5", x65
    x66 = 0.5
    x66 = fl // 3
    print "fl // 3", x66
    x67 = 0.5
    x67 = fl // ab
    print "fl // ab", x67
    x68 = 0.5
    x68 = fl // ng
    print "fl // ng", x68
    x69 = 0.5
    x69 = it // fl
    print "it // fl", x69
    x70 = 0.5
    x70 = it // it
    print "it // it", x70
    x71 = 0.5
    x71 = it // af
    print "it // af", x71
    x72 = 0.5
    x72 = it // ai
    print "it // ai", x72
    x73 = 0.5
    x73 = it // 2.5
    print "it // 2.5", x73
    x74 = 0.5
    x74 = it // 3
    print "it // 3", x74
    x75 = 0.5
    x75 = it // ab
    print "it // ab", x75
    x76 = 0.5
    x76 = it // ng
    print "it // ng", x76
    x77 = 0.5
    x77 = af // fl
    print "af // fl", x77
    x78 = 0.5
    x78 = af // it
    print "af // it", x78
    x79 = 0.5
    x79 = af // af
    print "af // af", x79
    x80 = 0.5
    x80 = af // ai
    print "af // ai", x80
    x81 = 0.5
    x81 = af // 2.5
    print "af // 2.5", x81
    x82 = 0.5
    x82 = af // 3
    print "af // 3", x82
    x83 = 0.5
    x83 = af // ab
    print "af // ab", x83
    x84 = 0.5
    x84 = af // ng
    print "af // ng", x84
    x85 = 0.5
    x85 = ai // fl
    print "ai // fl", x85
    x86 = 0.5
    x86 = ai // it
    print "ai // it", x86
    x87 = 0.5
    x87 = ai // af
    print "ai // af", x87
    x88 = 0.5
    x88 = ai // ai
    print "ai // ai", x88
    x89 = 0.5
    x89 = ai // 2.5
    print "ai // 2.5", x89
    x90 = 0.5
    x90 = ai // 3
    print "ai // 3", x90
    x91 = 0.5
    x91 = ai // ab
    print "ai // ab", x91
    x92 = 0.5
    x92 = ai // ng
    print "ai // ng", x92
    x93 = 0.5
    x93 = 2.5 // fl
    print "2.5 // fl", x93
    x94 = 0.5
    x94 = 2.5 // it
    print "2.5 // it", x94
    x95 = 0.5
    x95 = 2.5 // af
    print "2.5 // af", x95
    x96 = 0.5
    x96 = 2.5 // ai
    print "2.5 // ai", x96
    x97 = 0.5
    x97 = 2.5 // ab
    print "2.5 // ab", x97
    x98 = 0.5
    x98 = 2.5 // ng
    print "2.5 // ng", x98
    x99 = 0.5
    x99 = 3 // fl
    print "3 // fl", x99
    x100 = 0.5
    x100 = 3 // it
    print "3 // it", x100
    x101 = 0.5
    x101 = 3 // af
    print "3 // af", x101
    x102 = 0.5
    x102 = 3 // ai
    print "3 // ai", x102
    x103 = 0.5
    x103 = 3 // ab
    print "3 // ab", x103
    x104 = 0.5
    x104 = 3 // ng
    print "3 // ng", x104
    x105 = 0.5
    x105 = ab // fl
    print "ab // fl", x105
    x106 = 0.5
    x106 = ab // it
    print "ab // it", x106
    x107 = 0.5
    x107 = ab // af
    print "ab // af", x107
    x108 = 0.5
    x108 = ab // ai
    print "ab // ai", x108
    x109 = 0.5
    x109 = ab // 2.5
    print "ab // 2.5", x109
    x110 = 0.5
    x110 = ab // 3
    print "ab // 3", x110
    x111 = 0.5
    x111 = ab // ab
    print "ab // ab", x111
    x112 = 0.5
    x112 = ab // ng
    print "ab // ng", x112
    x113 = 0.5
    x113 = ng // fl
    print "ng // fl", x113
    x114 = 0.5
    x114 = ng // it
    print "ng // it", x114
    x115 = 0.5
    x115 = ng // af
    print "ng // af", x115
    x116 = 0.5
    x116 = ng // ai
    print "ng // ai", x116
    x117 = 0.5
    x117 = ng // 2.5
    print "ng // 2.5", x117
    x118 = 0.5
    x118 = ng // 3
    print "ng // 3", x118
    x119 = 0.5
    x119 = ng // ab
    print "ng // ab", x119
    x120 = 0.5
    x120 = ng // ng
    print "ng // ng", x120
    t = 0.5
    t = 1.0 + fl % 2.0 * 3
    print "tree", t
    u = 0.0
    u += fl // 2.0
    u += fl % 2.0
    print "augmented", u
    w = 0.25
    w = -fl % 2.0
    print "negative", w
    z = 1.5
    z = 1e300 % 7.0
    print "large", z
end
call drive(4.75, 5, True)
