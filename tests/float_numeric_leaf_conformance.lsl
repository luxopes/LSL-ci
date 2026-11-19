# Float výrazy s vnořenými operátory (včetně ^) a hodnotami Any jako listy,
# porovnání a lokální Float. 0.10.11-0.10.13 převedly výsledek Float ^ Int
# jako Int (1.0 / (2.0 ^ 3) = 3.9e-14). Očekávaný výstup z překladače 0.10.10
# (bez odchylek); kontroluje tools/release/differential_check.py.
class Box:
    function init(self, v, n):
        self.v = v
        self.n = n
    end
end
function pick(x):
    if x > 0:
        return 2.5
    end
    return 3
end
function drive(af, ai, ab):
    fl = Float(1.5)
    it = 3
    lst = [2.5, 4]
    d = {"k": 3.5, "n": 7}
    obj = Box(9.5, 2)
    v1 = 0.25
    v1 = 1.0 / (fl ^ 3)
    print 1, v1, 1.0 / (fl ^ 3)
    if 1.0 / (fl ^ 3) > 1.0:
        print "gt"
    end
    v2 = 0.25
    v2 = (fl ^ 3) * 1.0
    print 2, v2, (fl ^ 3) * 1.0
    if (fl ^ 3) * 1.0 > 1.0:
        print "gt"
    end
    v3 = 0.25
    v3 = 1.0 + (fl ^ 3)
    print 3, v3, 1.0 + (fl ^ 3)
    if 1.0 + (fl ^ 3) > 1.0:
        print "gt"
    end
    v4 = 0.25
    v4 = (fl ^ 3) - 0.5
    print 4, v4, (fl ^ 3) - 0.5
    if (fl ^ 3) - 0.5 > 1.0:
        print "gt"
    end
    v5 = 0.25
    v5 = 2.0 * (fl ^ 3) + fl
    print 5, v5, 2.0 * (fl ^ 3) + fl
    if 2.0 * (fl ^ 3) + fl > 1.0:
        print "gt"
    end
    v6 = 0.25
    v6 = (fl ^ 3) / 4.0 - fl * 0.5
    print 6, v6, (fl ^ 3) / 4.0 - fl * 0.5
    if (fl ^ 3) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w7 = 0.5
    w7 = fl ^ 3
    print 7, w7, fl ^ 3 < 2.0, fl ^ 3 == 8.0
    v8 = 0.25
    v8 = 1.0 / (2.0 ^ it)
    print 8, v8, 1.0 / (2.0 ^ it)
    if 1.0 / (2.0 ^ it) > 1.0:
        print "gt"
    end
    v9 = 0.25
    v9 = (2.0 ^ it) * 1.0
    print 9, v9, (2.0 ^ it) * 1.0
    if (2.0 ^ it) * 1.0 > 1.0:
        print "gt"
    end
    v10 = 0.25
    v10 = 1.0 + (2.0 ^ it)
    print 10, v10, 1.0 + (2.0 ^ it)
    if 1.0 + (2.0 ^ it) > 1.0:
        print "gt"
    end
    v11 = 0.25
    v11 = (2.0 ^ it) - 0.5
    print 11, v11, (2.0 ^ it) - 0.5
    if (2.0 ^ it) - 0.5 > 1.0:
        print "gt"
    end
    v12 = 0.25
    v12 = 2.0 * (2.0 ^ it) + fl
    print 12, v12, 2.0 * (2.0 ^ it) + fl
    if 2.0 * (2.0 ^ it) + fl > 1.0:
        print "gt"
    end
    v13 = 0.25
    v13 = (2.0 ^ it) / 4.0 - fl * 0.5
    print 13, v13, (2.0 ^ it) / 4.0 - fl * 0.5
    if (2.0 ^ it) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w14 = 0.5
    w14 = 2.0 ^ it
    print 14, w14, 2.0 ^ it < 2.0, 2.0 ^ it == 8.0
    v15 = 0.25
    v15 = 1.0 / (it ^ 2)
    print 15, v15, 1.0 / (it ^ 2)
    if 1.0 / (it ^ 2) > 1.0:
        print "gt"
    end
    v16 = 0.25
    v16 = (it ^ 2) * 1.0
    print 16, v16, (it ^ 2) * 1.0
    if (it ^ 2) * 1.0 > 1.0:
        print "gt"
    end
    v17 = 0.25
    v17 = 1.0 + (it ^ 2)
    print 17, v17, 1.0 + (it ^ 2)
    if 1.0 + (it ^ 2) > 1.0:
        print "gt"
    end
    v18 = 0.25
    v18 = (it ^ 2) - 0.5
    print 18, v18, (it ^ 2) - 0.5
    if (it ^ 2) - 0.5 > 1.0:
        print "gt"
    end
    v19 = 0.25
    v19 = 2.0 * (it ^ 2) + fl
    print 19, v19, 2.0 * (it ^ 2) + fl
    if 2.0 * (it ^ 2) + fl > 1.0:
        print "gt"
    end
    v20 = 0.25
    v20 = (it ^ 2) / 4.0 - fl * 0.5
    print 20, v20, (it ^ 2) / 4.0 - fl * 0.5
    if (it ^ 2) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w21 = 0.5
    w21 = it ^ 2
    print 21, w21, it ^ 2 < 2.0, it ^ 2 == 8.0
    v22 = 0.25
    v22 = 1.0 / (af ^ 2)
    print 22, v22, 1.0 / (af ^ 2)
    if 1.0 / (af ^ 2) > 1.0:
        print "gt"
    end
    v23 = 0.25
    v23 = (af ^ 2) * 1.0
    print 23, v23, (af ^ 2) * 1.0
    if (af ^ 2) * 1.0 > 1.0:
        print "gt"
    end
    v24 = 0.25
    v24 = 1.0 + (af ^ 2)
    print 24, v24, 1.0 + (af ^ 2)
    if 1.0 + (af ^ 2) > 1.0:
        print "gt"
    end
    v25 = 0.25
    v25 = (af ^ 2) - 0.5
    print 25, v25, (af ^ 2) - 0.5
    if (af ^ 2) - 0.5 > 1.0:
        print "gt"
    end
    v26 = 0.25
    v26 = 2.0 * (af ^ 2) + fl
    print 26, v26, 2.0 * (af ^ 2) + fl
    if 2.0 * (af ^ 2) + fl > 1.0:
        print "gt"
    end
    v27 = 0.25
    v27 = (af ^ 2) / 4.0 - fl * 0.5
    print 27, v27, (af ^ 2) / 4.0 - fl * 0.5
    if (af ^ 2) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w28 = 0.5
    w28 = af ^ 2
    print 28, w28, af ^ 2 < 2.0, af ^ 2 == 8.0
    v29 = 0.25
    v29 = 1.0 / (ai ^ 2)
    print 29, v29, 1.0 / (ai ^ 2)
    if 1.0 / (ai ^ 2) > 1.0:
        print "gt"
    end
    v30 = 0.25
    v30 = (ai ^ 2) * 1.0
    print 30, v30, (ai ^ 2) * 1.0
    if (ai ^ 2) * 1.0 > 1.0:
        print "gt"
    end
    v31 = 0.25
    v31 = 1.0 + (ai ^ 2)
    print 31, v31, 1.0 + (ai ^ 2)
    if 1.0 + (ai ^ 2) > 1.0:
        print "gt"
    end
    v32 = 0.25
    v32 = (ai ^ 2) - 0.5
    print 32, v32, (ai ^ 2) - 0.5
    if (ai ^ 2) - 0.5 > 1.0:
        print "gt"
    end
    v33 = 0.25
    v33 = 2.0 * (ai ^ 2) + fl
    print 33, v33, 2.0 * (ai ^ 2) + fl
    if 2.0 * (ai ^ 2) + fl > 1.0:
        print "gt"
    end
    v34 = 0.25
    v34 = (ai ^ 2) / 4.0 - fl * 0.5
    print 34, v34, (ai ^ 2) / 4.0 - fl * 0.5
    if (ai ^ 2) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w35 = 0.5
    w35 = ai ^ 2
    print 35, w35, ai ^ 2 < 2.0, ai ^ 2 == 8.0
    v36 = 0.25
    v36 = 1.0 / (fl ^ ai)
    print 36, v36, 1.0 / (fl ^ ai)
    if 1.0 / (fl ^ ai) > 1.0:
        print "gt"
    end
    v37 = 0.25
    v37 = (fl ^ ai) * 1.0
    print 37, v37, (fl ^ ai) * 1.0
    if (fl ^ ai) * 1.0 > 1.0:
        print "gt"
    end
    v38 = 0.25
    v38 = 1.0 + (fl ^ ai)
    print 38, v38, 1.0 + (fl ^ ai)
    if 1.0 + (fl ^ ai) > 1.0:
        print "gt"
    end
    v39 = 0.25
    v39 = (fl ^ ai) - 0.5
    print 39, v39, (fl ^ ai) - 0.5
    if (fl ^ ai) - 0.5 > 1.0:
        print "gt"
    end
    v40 = 0.25
    v40 = 2.0 * (fl ^ ai) + fl
    print 40, v40, 2.0 * (fl ^ ai) + fl
    if 2.0 * (fl ^ ai) + fl > 1.0:
        print "gt"
    end
    v41 = 0.25
    v41 = (fl ^ ai) / 4.0 - fl * 0.5
    print 41, v41, (fl ^ ai) / 4.0 - fl * 0.5
    if (fl ^ ai) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w42 = 0.5
    w42 = fl ^ ai
    print 42, w42, fl ^ ai < 2.0, fl ^ ai == 8.0
    v43 = 0.25
    v43 = 1.0 / ((fl + 1) ^ 2)
    print 43, v43, 1.0 / ((fl + 1) ^ 2)
    if 1.0 / ((fl + 1) ^ 2) > 1.0:
        print "gt"
    end
    v44 = 0.25
    v44 = ((fl + 1) ^ 2) * 1.0
    print 44, v44, ((fl + 1) ^ 2) * 1.0
    if ((fl + 1) ^ 2) * 1.0 > 1.0:
        print "gt"
    end
    v45 = 0.25
    v45 = 1.0 + ((fl + 1) ^ 2)
    print 45, v45, 1.0 + ((fl + 1) ^ 2)
    if 1.0 + ((fl + 1) ^ 2) > 1.0:
        print "gt"
    end
    v46 = 0.25
    v46 = ((fl + 1) ^ 2) - 0.5
    print 46, v46, ((fl + 1) ^ 2) - 0.5
    if ((fl + 1) ^ 2) - 0.5 > 1.0:
        print "gt"
    end
    v47 = 0.25
    v47 = 2.0 * ((fl + 1) ^ 2) + fl
    print 47, v47, 2.0 * ((fl + 1) ^ 2) + fl
    if 2.0 * ((fl + 1) ^ 2) + fl > 1.0:
        print "gt"
    end
    v48 = 0.25
    v48 = ((fl + 1) ^ 2) / 4.0 - fl * 0.5
    print 48, v48, ((fl + 1) ^ 2) / 4.0 - fl * 0.5
    if ((fl + 1) ^ 2) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w49 = 0.5
    w49 = (fl + 1) ^ 2
    print 49, w49, (fl + 1) ^ 2 < 2.0, (fl + 1) ^ 2 == 8.0
    v50 = 0.25
    v50 = 1.0 / (fl % 2.0)
    print 50, v50, 1.0 / (fl % 2.0)
    if 1.0 / (fl % 2.0) > 1.0:
        print "gt"
    end
    v51 = 0.25
    v51 = (fl % 2.0) * 1.0
    print 51, v51, (fl % 2.0) * 1.0
    if (fl % 2.0) * 1.0 > 1.0:
        print "gt"
    end
    v52 = 0.25
    v52 = 1.0 + (fl % 2.0)
    print 52, v52, 1.0 + (fl % 2.0)
    if 1.0 + (fl % 2.0) > 1.0:
        print "gt"
    end
    v53 = 0.25
    v53 = (fl % 2.0) - 0.5
    print 53, v53, (fl % 2.0) - 0.5
    if (fl % 2.0) - 0.5 > 1.0:
        print "gt"
    end
    v54 = 0.25
    v54 = 2.0 * (fl % 2.0) + fl
    print 54, v54, 2.0 * (fl % 2.0) + fl
    if 2.0 * (fl % 2.0) + fl > 1.0:
        print "gt"
    end
    v55 = 0.25
    v55 = (fl % 2.0) / 4.0 - fl * 0.5
    print 55, v55, (fl % 2.0) / 4.0 - fl * 0.5
    if (fl % 2.0) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w56 = 0.5
    w56 = fl % 2.0
    print 56, w56, fl % 2.0 < 2.0, fl % 2.0 == 8.0
    v57 = 0.25
    v57 = 1.0 / (fl // 2.0)
    print 57, v57, 1.0 / (fl // 2.0)
    if 1.0 / (fl // 2.0) > 1.0:
        print "gt"
    end
    v58 = 0.25
    v58 = (fl // 2.0) * 1.0
    print 58, v58, (fl // 2.0) * 1.0
    if (fl // 2.0) * 1.0 > 1.0:
        print "gt"
    end
    v59 = 0.25
    v59 = 1.0 + (fl // 2.0)
    print 59, v59, 1.0 + (fl // 2.0)
    if 1.0 + (fl // 2.0) > 1.0:
        print "gt"
    end
    v60 = 0.25
    v60 = (fl // 2.0) - 0.5
    print 60, v60, (fl // 2.0) - 0.5
    if (fl // 2.0) - 0.5 > 1.0:
        print "gt"
    end
    v61 = 0.25
    v61 = 2.0 * (fl // 2.0) + fl
    print 61, v61, 2.0 * (fl // 2.0) + fl
    if 2.0 * (fl // 2.0) + fl > 1.0:
        print "gt"
    end
    v62 = 0.25
    v62 = (fl // 2.0) / 4.0 - fl * 0.5
    print 62, v62, (fl // 2.0) / 4.0 - fl * 0.5
    if (fl // 2.0) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w63 = 0.5
    w63 = fl // 2.0
    print 63, w63, fl // 2.0 < 2.0, fl // 2.0 == 8.0
    v64 = 0.25
    v64 = 1.0 / (ai % 3)
    print 64, v64, 1.0 / (ai % 3)
    if 1.0 / (ai % 3) > 1.0:
        print "gt"
    end
    v65 = 0.25
    v65 = (ai % 3) * 1.0
    print 65, v65, (ai % 3) * 1.0
    if (ai % 3) * 1.0 > 1.0:
        print "gt"
    end
    v66 = 0.25
    v66 = 1.0 + (ai % 3)
    print 66, v66, 1.0 + (ai % 3)
    if 1.0 + (ai % 3) > 1.0:
        print "gt"
    end
    v67 = 0.25
    v67 = (ai % 3) - 0.5
    print 67, v67, (ai % 3) - 0.5
    if (ai % 3) - 0.5 > 1.0:
        print "gt"
    end
    v68 = 0.25
    v68 = 2.0 * (ai % 3) + fl
    print 68, v68, 2.0 * (ai % 3) + fl
    if 2.0 * (ai % 3) + fl > 1.0:
        print "gt"
    end
    v69 = 0.25
    v69 = (ai % 3) / 4.0 - fl * 0.5
    print 69, v69, (ai % 3) / 4.0 - fl * 0.5
    if (ai % 3) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w70 = 0.5
    w70 = ai % 3
    print 70, w70, ai % 3 < 2.0, ai % 3 == 8.0
    v71 = 0.25
    v71 = 1.0 / (af // 2)
    print 71, v71, 1.0 / (af // 2)
    if 1.0 / (af // 2) > 1.0:
        print "gt"
    end
    v72 = 0.25
    v72 = (af // 2) * 1.0
    print 72, v72, (af // 2) * 1.0
    if (af // 2) * 1.0 > 1.0:
        print "gt"
    end
    v73 = 0.25
    v73 = 1.0 + (af // 2)
    print 73, v73, 1.0 + (af // 2)
    if 1.0 + (af // 2) > 1.0:
        print "gt"
    end
    v74 = 0.25
    v74 = (af // 2) - 0.5
    print 74, v74, (af // 2) - 0.5
    if (af // 2) - 0.5 > 1.0:
        print "gt"
    end
    v75 = 0.25
    v75 = 2.0 * (af // 2) + fl
    print 75, v75, 2.0 * (af // 2) + fl
    if 2.0 * (af // 2) + fl > 1.0:
        print "gt"
    end
    v76 = 0.25
    v76 = (af // 2) / 4.0 - fl * 0.5
    print 76, v76, (af // 2) / 4.0 - fl * 0.5
    if (af // 2) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w77 = 0.5
    w77 = af // 2
    print 77, w77, af // 2 < 2.0, af // 2 == 8.0
    v78 = 0.25
    v78 = 1.0 / (fl / it)
    print 78, v78, 1.0 / (fl / it)
    if 1.0 / (fl / it) > 1.0:
        print "gt"
    end
    v79 = 0.25
    v79 = (fl / it) * 1.0
    print 79, v79, (fl / it) * 1.0
    if (fl / it) * 1.0 > 1.0:
        print "gt"
    end
    v80 = 0.25
    v80 = 1.0 + (fl / it)
    print 80, v80, 1.0 + (fl / it)
    if 1.0 + (fl / it) > 1.0:
        print "gt"
    end
    v81 = 0.25
    v81 = (fl / it) - 0.5
    print 81, v81, (fl / it) - 0.5
    if (fl / it) - 0.5 > 1.0:
        print "gt"
    end
    v82 = 0.25
    v82 = 2.0 * (fl / it) + fl
    print 82, v82, 2.0 * (fl / it) + fl
    if 2.0 * (fl / it) + fl > 1.0:
        print "gt"
    end
    v83 = 0.25
    v83 = (fl / it) / 4.0 - fl * 0.5
    print 83, v83, (fl / it) / 4.0 - fl * 0.5
    if (fl / it) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w84 = 0.5
    w84 = fl / it
    print 84, w84, fl / it < 2.0, fl / it == 8.0
    v85 = 0.25
    v85 = 1.0 / (ai / 2)
    print 85, v85, 1.0 / (ai / 2)
    if 1.0 / (ai / 2) > 1.0:
        print "gt"
    end
    v86 = 0.25
    v86 = (ai / 2) * 1.0
    print 86, v86, (ai / 2) * 1.0
    if (ai / 2) * 1.0 > 1.0:
        print "gt"
    end
    v87 = 0.25
    v87 = 1.0 + (ai / 2)
    print 87, v87, 1.0 + (ai / 2)
    if 1.0 + (ai / 2) > 1.0:
        print "gt"
    end
    v88 = 0.25
    v88 = (ai / 2) - 0.5
    print 88, v88, (ai / 2) - 0.5
    if (ai / 2) - 0.5 > 1.0:
        print "gt"
    end
    v89 = 0.25
    v89 = 2.0 * (ai / 2) + fl
    print 89, v89, 2.0 * (ai / 2) + fl
    if 2.0 * (ai / 2) + fl > 1.0:
        print "gt"
    end
    v90 = 0.25
    v90 = (ai / 2) / 4.0 - fl * 0.5
    print 90, v90, (ai / 2) / 4.0 - fl * 0.5
    if (ai / 2) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w91 = 0.5
    w91 = ai / 2
    print 91, w91, ai / 2 < 2.0, ai / 2 == 8.0
    v92 = 0.25
    v92 = 1.0 / (lst[0])
    print 92, v92, 1.0 / (lst[0])
    if 1.0 / (lst[0]) > 1.0:
        print "gt"
    end
    v93 = 0.25
    v93 = (lst[0]) * 1.0
    print 93, v93, (lst[0]) * 1.0
    if (lst[0]) * 1.0 > 1.0:
        print "gt"
    end
    v94 = 0.25
    v94 = 1.0 + (lst[0])
    print 94, v94, 1.0 + (lst[0])
    if 1.0 + (lst[0]) > 1.0:
        print "gt"
    end
    v95 = 0.25
    v95 = (lst[0]) - 0.5
    print 95, v95, (lst[0]) - 0.5
    if (lst[0]) - 0.5 > 1.0:
        print "gt"
    end
    v96 = 0.25
    v96 = 2.0 * (lst[0]) + fl
    print 96, v96, 2.0 * (lst[0]) + fl
    if 2.0 * (lst[0]) + fl > 1.0:
        print "gt"
    end
    v97 = 0.25
    v97 = (lst[0]) / 4.0 - fl * 0.5
    print 97, v97, (lst[0]) / 4.0 - fl * 0.5
    if (lst[0]) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w98 = 0.5
    w98 = lst[0]
    print 98, w98, lst[0] < 2.0, lst[0] == 8.0
    v99 = 0.25
    v99 = 1.0 / (lst[1])
    print 99, v99, 1.0 / (lst[1])
    if 1.0 / (lst[1]) > 1.0:
        print "gt"
    end
    v100 = 0.25
    v100 = (lst[1]) * 1.0
    print 100, v100, (lst[1]) * 1.0
    if (lst[1]) * 1.0 > 1.0:
        print "gt"
    end
    v101 = 0.25
    v101 = 1.0 + (lst[1])
    print 101, v101, 1.0 + (lst[1])
    if 1.0 + (lst[1]) > 1.0:
        print "gt"
    end
    v102 = 0.25
    v102 = (lst[1]) - 0.5
    print 102, v102, (lst[1]) - 0.5
    if (lst[1]) - 0.5 > 1.0:
        print "gt"
    end
    v103 = 0.25
    v103 = 2.0 * (lst[1]) + fl
    print 103, v103, 2.0 * (lst[1]) + fl
    if 2.0 * (lst[1]) + fl > 1.0:
        print "gt"
    end
    v104 = 0.25
    v104 = (lst[1]) / 4.0 - fl * 0.5
    print 104, v104, (lst[1]) / 4.0 - fl * 0.5
    if (lst[1]) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w105 = 0.5
    w105 = lst[1]
    print 105, w105, lst[1] < 2.0, lst[1] == 8.0
    v106 = 0.25
    v106 = 1.0 / (d["k"])
    print 106, v106, 1.0 / (d["k"])
    if 1.0 / (d["k"]) > 1.0:
        print "gt"
    end
    v107 = 0.25
    v107 = (d["k"]) * 1.0
    print 107, v107, (d["k"]) * 1.0
    if (d["k"]) * 1.0 > 1.0:
        print "gt"
    end
    v108 = 0.25
    v108 = 1.0 + (d["k"])
    print 108, v108, 1.0 + (d["k"])
    if 1.0 + (d["k"]) > 1.0:
        print "gt"
    end
    v109 = 0.25
    v109 = (d["k"]) - 0.5
    print 109, v109, (d["k"]) - 0.5
    if (d["k"]) - 0.5 > 1.0:
        print "gt"
    end
    v110 = 0.25
    v110 = 2.0 * (d["k"]) + fl
    print 110, v110, 2.0 * (d["k"]) + fl
    if 2.0 * (d["k"]) + fl > 1.0:
        print "gt"
    end
    v111 = 0.25
    v111 = (d["k"]) / 4.0 - fl * 0.5
    print 111, v111, (d["k"]) / 4.0 - fl * 0.5
    if (d["k"]) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w112 = 0.5
    w112 = d["k"]
    print 112, w112, d["k"] < 2.0, d["k"] == 8.0
    v113 = 0.25
    v113 = 1.0 / (d["n"])
    print 113, v113, 1.0 / (d["n"])
    if 1.0 / (d["n"]) > 1.0:
        print "gt"
    end
    v114 = 0.25
    v114 = (d["n"]) * 1.0
    print 114, v114, (d["n"]) * 1.0
    if (d["n"]) * 1.0 > 1.0:
        print "gt"
    end
    v115 = 0.25
    v115 = 1.0 + (d["n"])
    print 115, v115, 1.0 + (d["n"])
    if 1.0 + (d["n"]) > 1.0:
        print "gt"
    end
    v116 = 0.25
    v116 = (d["n"]) - 0.5
    print 116, v116, (d["n"]) - 0.5
    if (d["n"]) - 0.5 > 1.0:
        print "gt"
    end
    v117 = 0.25
    v117 = 2.0 * (d["n"]) + fl
    print 117, v117, 2.0 * (d["n"]) + fl
    if 2.0 * (d["n"]) + fl > 1.0:
        print "gt"
    end
    v118 = 0.25
    v118 = (d["n"]) / 4.0 - fl * 0.5
    print 118, v118, (d["n"]) / 4.0 - fl * 0.5
    if (d["n"]) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w119 = 0.5
    w119 = d["n"]
    print 119, w119, d["n"] < 2.0, d["n"] == 8.0
    v120 = 0.25
    v120 = 1.0 / (obj.v)
    print 120, v120, 1.0 / (obj.v)
    if 1.0 / (obj.v) > 1.0:
        print "gt"
    end
    v121 = 0.25
    v121 = (obj.v) * 1.0
    print 121, v121, (obj.v) * 1.0
    if (obj.v) * 1.0 > 1.0:
        print "gt"
    end
    v122 = 0.25
    v122 = 1.0 + (obj.v)
    print 122, v122, 1.0 + (obj.v)
    if 1.0 + (obj.v) > 1.0:
        print "gt"
    end
    v123 = 0.25
    v123 = (obj.v) - 0.5
    print 123, v123, (obj.v) - 0.5
    if (obj.v) - 0.5 > 1.0:
        print "gt"
    end
    v124 = 0.25
    v124 = 2.0 * (obj.v) + fl
    print 124, v124, 2.0 * (obj.v) + fl
    if 2.0 * (obj.v) + fl > 1.0:
        print "gt"
    end
    v125 = 0.25
    v125 = (obj.v) / 4.0 - fl * 0.5
    print 125, v125, (obj.v) / 4.0 - fl * 0.5
    if (obj.v) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w126 = 0.5
    w126 = obj.v
    print 126, w126, obj.v < 2.0, obj.v == 8.0
    v127 = 0.25
    v127 = 1.0 / (obj.n)
    print 127, v127, 1.0 / (obj.n)
    if 1.0 / (obj.n) > 1.0:
        print "gt"
    end
    v128 = 0.25
    v128 = (obj.n) * 1.0
    print 128, v128, (obj.n) * 1.0
    if (obj.n) * 1.0 > 1.0:
        print "gt"
    end
    v129 = 0.25
    v129 = 1.0 + (obj.n)
    print 129, v129, 1.0 + (obj.n)
    if 1.0 + (obj.n) > 1.0:
        print "gt"
    end
    v130 = 0.25
    v130 = (obj.n) - 0.5
    print 130, v130, (obj.n) - 0.5
    if (obj.n) - 0.5 > 1.0:
        print "gt"
    end
    v131 = 0.25
    v131 = 2.0 * (obj.n) + fl
    print 131, v131, 2.0 * (obj.n) + fl
    if 2.0 * (obj.n) + fl > 1.0:
        print "gt"
    end
    v132 = 0.25
    v132 = (obj.n) / 4.0 - fl * 0.5
    print 132, v132, (obj.n) / 4.0 - fl * 0.5
    if (obj.n) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w133 = 0.5
    w133 = obj.n
    print 133, w133, obj.n < 2.0, obj.n == 8.0
    v134 = 0.25
    v134 = 1.0 / (pick(1))
    print 134, v134, 1.0 / (pick(1))
    if 1.0 / (pick(1)) > 1.0:
        print "gt"
    end
    v135 = 0.25
    v135 = (pick(1)) * 1.0
    print 135, v135, (pick(1)) * 1.0
    if (pick(1)) * 1.0 > 1.0:
        print "gt"
    end
    v136 = 0.25
    v136 = 1.0 + (pick(1))
    print 136, v136, 1.0 + (pick(1))
    if 1.0 + (pick(1)) > 1.0:
        print "gt"
    end
    v137 = 0.25
    v137 = (pick(1)) - 0.5
    print 137, v137, (pick(1)) - 0.5
    if (pick(1)) - 0.5 > 1.0:
        print "gt"
    end
    v138 = 0.25
    v138 = 2.0 * (pick(1)) + fl
    print 138, v138, 2.0 * (pick(1)) + fl
    if 2.0 * (pick(1)) + fl > 1.0:
        print "gt"
    end
    v139 = 0.25
    v139 = (pick(1)) / 4.0 - fl * 0.5
    print 139, v139, (pick(1)) / 4.0 - fl * 0.5
    if (pick(1)) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w140 = 0.5
    w140 = pick(1)
    print 140, w140, pick(1) < 2.0, pick(1) == 8.0
    v141 = 0.25
    v141 = 1.0 / (pick(-1))
    print 141, v141, 1.0 / (pick(-1))
    if 1.0 / (pick(-1)) > 1.0:
        print "gt"
    end
    v142 = 0.25
    v142 = (pick(-1)) * 1.0
    print 142, v142, (pick(-1)) * 1.0
    if (pick(-1)) * 1.0 > 1.0:
        print "gt"
    end
    v143 = 0.25
    v143 = 1.0 + (pick(-1))
    print 143, v143, 1.0 + (pick(-1))
    if 1.0 + (pick(-1)) > 1.0:
        print "gt"
    end
    v144 = 0.25
    v144 = (pick(-1)) - 0.5
    print 144, v144, (pick(-1)) - 0.5
    if (pick(-1)) - 0.5 > 1.0:
        print "gt"
    end
    v145 = 0.25
    v145 = 2.0 * (pick(-1)) + fl
    print 145, v145, 2.0 * (pick(-1)) + fl
    if 2.0 * (pick(-1)) + fl > 1.0:
        print "gt"
    end
    v146 = 0.25
    v146 = (pick(-1)) / 4.0 - fl * 0.5
    print 146, v146, (pick(-1)) / 4.0 - fl * 0.5
    if (pick(-1)) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w147 = 0.5
    w147 = pick(-1)
    print 147, w147, pick(-1) < 2.0, pick(-1) == 8.0
    v148 = 0.25
    v148 = 1.0 / (abs(af))
    print 148, v148, 1.0 / (abs(af))
    if 1.0 / (abs(af)) > 1.0:
        print "gt"
    end
    v149 = 0.25
    v149 = (abs(af)) * 1.0
    print 149, v149, (abs(af)) * 1.0
    if (abs(af)) * 1.0 > 1.0:
        print "gt"
    end
    v150 = 0.25
    v150 = 1.0 + (abs(af))
    print 150, v150, 1.0 + (abs(af))
    if 1.0 + (abs(af)) > 1.0:
        print "gt"
    end
    v151 = 0.25
    v151 = (abs(af)) - 0.5
    print 151, v151, (abs(af)) - 0.5
    if (abs(af)) - 0.5 > 1.0:
        print "gt"
    end
    v152 = 0.25
    v152 = 2.0 * (abs(af)) + fl
    print 152, v152, 2.0 * (abs(af)) + fl
    if 2.0 * (abs(af)) + fl > 1.0:
        print "gt"
    end
    v153 = 0.25
    v153 = (abs(af)) / 4.0 - fl * 0.5
    print 153, v153, (abs(af)) / 4.0 - fl * 0.5
    if (abs(af)) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w154 = 0.5
    w154 = abs(af)
    print 154, w154, abs(af) < 2.0, abs(af) == 8.0
    v155 = 0.25
    v155 = 1.0 / (min(af, ai))
    print 155, v155, 1.0 / (min(af, ai))
    if 1.0 / (min(af, ai)) > 1.0:
        print "gt"
    end
    v156 = 0.25
    v156 = (min(af, ai)) * 1.0
    print 156, v156, (min(af, ai)) * 1.0
    if (min(af, ai)) * 1.0 > 1.0:
        print "gt"
    end
    v157 = 0.25
    v157 = 1.0 + (min(af, ai))
    print 157, v157, 1.0 + (min(af, ai))
    if 1.0 + (min(af, ai)) > 1.0:
        print "gt"
    end
    v158 = 0.25
    v158 = (min(af, ai)) - 0.5
    print 158, v158, (min(af, ai)) - 0.5
    if (min(af, ai)) - 0.5 > 1.0:
        print "gt"
    end
    v159 = 0.25
    v159 = 2.0 * (min(af, ai)) + fl
    print 159, v159, 2.0 * (min(af, ai)) + fl
    if 2.0 * (min(af, ai)) + fl > 1.0:
        print "gt"
    end
    v160 = 0.25
    v160 = (min(af, ai)) / 4.0 - fl * 0.5
    print 160, v160, (min(af, ai)) / 4.0 - fl * 0.5
    if (min(af, ai)) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w161 = 0.5
    w161 = min(af, ai)
    print 161, w161, min(af, ai) < 2.0, min(af, ai) == 8.0
    v162 = 0.25
    v162 = 1.0 / (max(fl, ai))
    print 162, v162, 1.0 / (max(fl, ai))
    if 1.0 / (max(fl, ai)) > 1.0:
        print "gt"
    end
    v163 = 0.25
    v163 = (max(fl, ai)) * 1.0
    print 163, v163, (max(fl, ai)) * 1.0
    if (max(fl, ai)) * 1.0 > 1.0:
        print "gt"
    end
    v164 = 0.25
    v164 = 1.0 + (max(fl, ai))
    print 164, v164, 1.0 + (max(fl, ai))
    if 1.0 + (max(fl, ai)) > 1.0:
        print "gt"
    end
    v165 = 0.25
    v165 = (max(fl, ai)) - 0.5
    print 165, v165, (max(fl, ai)) - 0.5
    if (max(fl, ai)) - 0.5 > 1.0:
        print "gt"
    end
    v166 = 0.25
    v166 = 2.0 * (max(fl, ai)) + fl
    print 166, v166, 2.0 * (max(fl, ai)) + fl
    if 2.0 * (max(fl, ai)) + fl > 1.0:
        print "gt"
    end
    v167 = 0.25
    v167 = (max(fl, ai)) / 4.0 - fl * 0.5
    print 167, v167, (max(fl, ai)) / 4.0 - fl * 0.5
    if (max(fl, ai)) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w168 = 0.5
    w168 = max(fl, ai)
    print 168, w168, max(fl, ai) < 2.0, max(fl, ai) == 8.0
    v169 = 0.25
    v169 = 1.0 / (-af)
    print 169, v169, 1.0 / (-af)
    if 1.0 / (-af) > 1.0:
        print "gt"
    end
    v170 = 0.25
    v170 = (-af) * 1.0
    print 170, v170, (-af) * 1.0
    if (-af) * 1.0 > 1.0:
        print "gt"
    end
    v171 = 0.25
    v171 = 1.0 + (-af)
    print 171, v171, 1.0 + (-af)
    if 1.0 + (-af) > 1.0:
        print "gt"
    end
    v172 = 0.25
    v172 = (-af) - 0.5
    print 172, v172, (-af) - 0.5
    if (-af) - 0.5 > 1.0:
        print "gt"
    end
    v173 = 0.25
    v173 = 2.0 * (-af) + fl
    print 173, v173, 2.0 * (-af) + fl
    if 2.0 * (-af) + fl > 1.0:
        print "gt"
    end
    v174 = 0.25
    v174 = (-af) / 4.0 - fl * 0.5
    print 174, v174, (-af) / 4.0 - fl * 0.5
    if (-af) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w175 = 0.5
    w175 = -af
    print 175, w175, -af < 2.0, -af == 8.0
    v176 = 0.25
    v176 = 1.0 / (ai)
    print 176, v176, 1.0 / (ai)
    if 1.0 / (ai) > 1.0:
        print "gt"
    end
    v177 = 0.25
    v177 = (ai) * 1.0
    print 177, v177, (ai) * 1.0
    if (ai) * 1.0 > 1.0:
        print "gt"
    end
    v178 = 0.25
    v178 = 1.0 + (ai)
    print 178, v178, 1.0 + (ai)
    if 1.0 + (ai) > 1.0:
        print "gt"
    end
    v179 = 0.25
    v179 = (ai) - 0.5
    print 179, v179, (ai) - 0.5
    if (ai) - 0.5 > 1.0:
        print "gt"
    end
    v180 = 0.25
    v180 = 2.0 * (ai) + fl
    print 180, v180, 2.0 * (ai) + fl
    if 2.0 * (ai) + fl > 1.0:
        print "gt"
    end
    v181 = 0.25
    v181 = (ai) / 4.0 - fl * 0.5
    print 181, v181, (ai) / 4.0 - fl * 0.5
    if (ai) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w182 = 0.5
    w182 = ai
    print 182, w182, ai < 2.0, ai == 8.0
    v183 = 0.25
    v183 = 1.0 / (af)
    print 183, v183, 1.0 / (af)
    if 1.0 / (af) > 1.0:
        print "gt"
    end
    v184 = 0.25
    v184 = (af) * 1.0
    print 184, v184, (af) * 1.0
    if (af) * 1.0 > 1.0:
        print "gt"
    end
    v185 = 0.25
    v185 = 1.0 + (af)
    print 185, v185, 1.0 + (af)
    if 1.0 + (af) > 1.0:
        print "gt"
    end
    v186 = 0.25
    v186 = (af) - 0.5
    print 186, v186, (af) - 0.5
    if (af) - 0.5 > 1.0:
        print "gt"
    end
    v187 = 0.25
    v187 = 2.0 * (af) + fl
    print 187, v187, 2.0 * (af) + fl
    if 2.0 * (af) + fl > 1.0:
        print "gt"
    end
    v188 = 0.25
    v188 = (af) / 4.0 - fl * 0.5
    print 188, v188, (af) / 4.0 - fl * 0.5
    if (af) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w189 = 0.5
    w189 = af
    print 189, w189, af < 2.0, af == 8.0
    v190 = 0.25
    v190 = 1.0 / (Float(ai))
    print 190, v190, 1.0 / (Float(ai))
    if 1.0 / (Float(ai)) > 1.0:
        print "gt"
    end
    v191 = 0.25
    v191 = (Float(ai)) * 1.0
    print 191, v191, (Float(ai)) * 1.0
    if (Float(ai)) * 1.0 > 1.0:
        print "gt"
    end
    v192 = 0.25
    v192 = 1.0 + (Float(ai))
    print 192, v192, 1.0 + (Float(ai))
    if 1.0 + (Float(ai)) > 1.0:
        print "gt"
    end
    v193 = 0.25
    v193 = (Float(ai)) - 0.5
    print 193, v193, (Float(ai)) - 0.5
    if (Float(ai)) - 0.5 > 1.0:
        print "gt"
    end
    v194 = 0.25
    v194 = 2.0 * (Float(ai)) + fl
    print 194, v194, 2.0 * (Float(ai)) + fl
    if 2.0 * (Float(ai)) + fl > 1.0:
        print "gt"
    end
    v195 = 0.25
    v195 = (Float(ai)) / 4.0 - fl * 0.5
    print 195, v195, (Float(ai)) / 4.0 - fl * 0.5
    if (Float(ai)) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w196 = 0.5
    w196 = Float(ai)
    print 196, w196, Float(ai) < 2.0, Float(ai) == 8.0
    v197 = 0.25
    v197 = 1.0 / (sum(lst))
    print 197, v197, 1.0 / (sum(lst))
    if 1.0 / (sum(lst)) > 1.0:
        print "gt"
    end
    v198 = 0.25
    v198 = (sum(lst)) * 1.0
    print 198, v198, (sum(lst)) * 1.0
    if (sum(lst)) * 1.0 > 1.0:
        print "gt"
    end
    v199 = 0.25
    v199 = 1.0 + (sum(lst))
    print 199, v199, 1.0 + (sum(lst))
    if 1.0 + (sum(lst)) > 1.0:
        print "gt"
    end
    v200 = 0.25
    v200 = (sum(lst)) - 0.5
    print 200, v200, (sum(lst)) - 0.5
    if (sum(lst)) - 0.5 > 1.0:
        print "gt"
    end
    v201 = 0.25
    v201 = 2.0 * (sum(lst)) + fl
    print 201, v201, 2.0 * (sum(lst)) + fl
    if 2.0 * (sum(lst)) + fl > 1.0:
        print "gt"
    end
    v202 = 0.25
    v202 = (sum(lst)) / 4.0 - fl * 0.5
    print 202, v202, (sum(lst)) / 4.0 - fl * 0.5
    if (sum(lst)) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w203 = 0.5
    w203 = sum(lst)
    print 203, w203, sum(lst) < 2.0, sum(lst) == 8.0
    v204 = 0.25
    v204 = 1.0 / (len(lst))
    print 204, v204, 1.0 / (len(lst))
    if 1.0 / (len(lst)) > 1.0:
        print "gt"
    end
    v205 = 0.25
    v205 = (len(lst)) * 1.0
    print 205, v205, (len(lst)) * 1.0
    if (len(lst)) * 1.0 > 1.0:
        print "gt"
    end
    v206 = 0.25
    v206 = 1.0 + (len(lst))
    print 206, v206, 1.0 + (len(lst))
    if 1.0 + (len(lst)) > 1.0:
        print "gt"
    end
    v207 = 0.25
    v207 = (len(lst)) - 0.5
    print 207, v207, (len(lst)) - 0.5
    if (len(lst)) - 0.5 > 1.0:
        print "gt"
    end
    v208 = 0.25
    v208 = 2.0 * (len(lst)) + fl
    print 208, v208, 2.0 * (len(lst)) + fl
    if 2.0 * (len(lst)) + fl > 1.0:
        print "gt"
    end
    v209 = 0.25
    v209 = (len(lst)) / 4.0 - fl * 0.5
    print 209, v209, (len(lst)) / 4.0 - fl * 0.5
    if (len(lst)) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w210 = 0.5
    w210 = len(lst)
    print 210, w210, len(lst) < 2.0, len(lst) == 8.0
    v211 = 0.25
    v211 = 1.0 / (ab)
    print 211, v211, 1.0 / (ab)
    if 1.0 / (ab) > 1.0:
        print "gt"
    end
    v212 = 0.25
    v212 = (ab) * 1.0
    print 212, v212, (ab) * 1.0
    if (ab) * 1.0 > 1.0:
        print "gt"
    end
    v213 = 0.25
    v213 = 1.0 + (ab)
    print 213, v213, 1.0 + (ab)
    if 1.0 + (ab) > 1.0:
        print "gt"
    end
    v214 = 0.25
    v214 = (ab) - 0.5
    print 214, v214, (ab) - 0.5
    if (ab) - 0.5 > 1.0:
        print "gt"
    end
    v215 = 0.25
    v215 = 2.0 * (ab) + fl
    print 215, v215, 2.0 * (ab) + fl
    if 2.0 * (ab) + fl > 1.0:
        print "gt"
    end
    v216 = 0.25
    v216 = (ab) / 4.0 - fl * 0.5
    print 216, v216, (ab) / 4.0 - fl * 0.5
    if (ab) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w217 = 0.5
    w217 = ab
    print 217, w217, ab < 2.0, ab == 8.0
    v218 = 0.25
    v218 = 1.0 / (it * fl)
    print 218, v218, 1.0 / (it * fl)
    if 1.0 / (it * fl) > 1.0:
        print "gt"
    end
    v219 = 0.25
    v219 = (it * fl) * 1.0
    print 219, v219, (it * fl) * 1.0
    if (it * fl) * 1.0 > 1.0:
        print "gt"
    end
    v220 = 0.25
    v220 = 1.0 + (it * fl)
    print 220, v220, 1.0 + (it * fl)
    if 1.0 + (it * fl) > 1.0:
        print "gt"
    end
    v221 = 0.25
    v221 = (it * fl) - 0.5
    print 221, v221, (it * fl) - 0.5
    if (it * fl) - 0.5 > 1.0:
        print "gt"
    end
    v222 = 0.25
    v222 = 2.0 * (it * fl) + fl
    print 222, v222, 2.0 * (it * fl) + fl
    if 2.0 * (it * fl) + fl > 1.0:
        print "gt"
    end
    v223 = 0.25
    v223 = (it * fl) / 4.0 - fl * 0.5
    print 223, v223, (it * fl) / 4.0 - fl * 0.5
    if (it * fl) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w224 = 0.5
    w224 = it * fl
    print 224, w224, it * fl < 2.0, it * fl == 8.0
    v225 = 0.25
    v225 = 1.0 / (fl if ai > 0 else it)
    print 225, v225, 1.0 / (fl if ai > 0 else it)
    if 1.0 / (fl if ai > 0 else it) > 1.0:
        print "gt"
    end
    v226 = 0.25
    v226 = (fl if ai > 0 else it) * 1.0
    print 226, v226, (fl if ai > 0 else it) * 1.0
    if (fl if ai > 0 else it) * 1.0 > 1.0:
        print "gt"
    end
    v227 = 0.25
    v227 = 1.0 + (fl if ai > 0 else it)
    print 227, v227, 1.0 + (fl if ai > 0 else it)
    if 1.0 + (fl if ai > 0 else it) > 1.0:
        print "gt"
    end
    v228 = 0.25
    v228 = (fl if ai > 0 else it) - 0.5
    print 228, v228, (fl if ai > 0 else it) - 0.5
    if (fl if ai > 0 else it) - 0.5 > 1.0:
        print "gt"
    end
    v229 = 0.25
    v229 = 2.0 * (fl if ai > 0 else it) + fl
    print 229, v229, 2.0 * (fl if ai > 0 else it) + fl
    if 2.0 * (fl if ai > 0 else it) + fl > 1.0:
        print "gt"
    end
    v230 = 0.25
    v230 = (fl if ai > 0 else it) / 4.0 - fl * 0.5
    print 230, v230, (fl if ai > 0 else it) / 4.0 - fl * 0.5
    if (fl if ai > 0 else it) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w231 = 0.5
    w231 = fl if ai > 0 else it
    print 231, w231, fl if ai > 0 else it < 2.0, fl if ai > 0 else it == 8.0
    v232 = 0.25
    v232 = 1.0 / (it if ai > 0 else fl)
    print 232, v232, 1.0 / (it if ai > 0 else fl)
    if 1.0 / (it if ai > 0 else fl) > 1.0:
        print "gt"
    end
    v233 = 0.25
    v233 = (it if ai > 0 else fl) * 1.0
    print 233, v233, (it if ai > 0 else fl) * 1.0
    if (it if ai > 0 else fl) * 1.0 > 1.0:
        print "gt"
    end
    v234 = 0.25
    v234 = 1.0 + (it if ai > 0 else fl)
    print 234, v234, 1.0 + (it if ai > 0 else fl)
    if 1.0 + (it if ai > 0 else fl) > 1.0:
        print "gt"
    end
    v235 = 0.25
    v235 = (it if ai > 0 else fl) - 0.5
    print 235, v235, (it if ai > 0 else fl) - 0.5
    if (it if ai > 0 else fl) - 0.5 > 1.0:
        print "gt"
    end
    v236 = 0.25
    v236 = 2.0 * (it if ai > 0 else fl) + fl
    print 236, v236, 2.0 * (it if ai > 0 else fl) + fl
    if 2.0 * (it if ai > 0 else fl) + fl > 1.0:
        print "gt"
    end
    v237 = 0.25
    v237 = (it if ai > 0 else fl) / 4.0 - fl * 0.5
    print 237, v237, (it if ai > 0 else fl) / 4.0 - fl * 0.5
    if (it if ai > 0 else fl) / 4.0 - fl * 0.5 > 1.0:
        print "gt"
    end
    w238 = 0.5
    w238 = it if ai > 0 else fl
    print 238, w238, it if ai > 0 else fl < 2.0, it if ai > 0 else fl == 8.0
end
call drive(2.5, 5, True)
tf = 1.5
ti = 3
tl = [2.5, 4]
print 1.0 / (tf ^ 3)
print (tf ^ 3) * 1.0
print 1.0 + (tf ^ 3)
print 1.0 / (2.0 ^ ti)
print (2.0 ^ ti) * 1.0
print 1.0 + (2.0 ^ ti)
print 1.0 / (tl[0])
print (tl[0]) * 1.0
print 1.0 + (tl[0])
print 1.0 / (tf % 2.0)
print (tf % 2.0) * 1.0
print 1.0 + (tf % 2.0)
