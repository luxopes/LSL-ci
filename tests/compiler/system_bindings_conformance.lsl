# Systémové bindingy (0.11.0): modul z adresáře `--system-bindings` je
# důvěryhodný (smí volat C i z veřejného programu), má přednost před místním
# souborem stejného jména; místní modul s voláním C je dál chyba; hlavička
# `# lsl: internal-abi` mimo zdroje LSL a systémové adresáře dá varování W3001.
# 0.11.2: hlavička v načteném modulu programu bez ní dá W3002, lsl compile
# hlavičku dodrží stejně jako lslc.
compiler = arg(1)
root = arg(2) + "/system-bindings"
call mkdir(root)
call mkdir(root + "/sys")
call mkdir(root + "/app")
call writefile(root + "/sys/demo_bind.lsl", "function pid():\n    return __lsl_qbe_call0(__lsl_symbol(\"getpid\")) > 0\nend\n")
call writefile(root + "/app/main.lsl", "load demo_bind\nprint demo_bind.pid()\n")
call writefile(root + "/app/raw_bind.lsl", "function pid():\n    return __lsl_qbe_call0(__lsl_symbol(\"getpid\")) > 0\nend\n")
call writefile(root + "/app/main_raw.lsl", "load raw_bind\nprint raw_bind.pid()\n")
call writefile(root + "/app/internal.lsl", "# lsl: internal-abi\nprint 1\n")
call writefile(root + "/sys/internal.lsl", "# lsl: internal-abi\nprint 2\n")

function compile(arguments):
    output = capture(compiler, arguments)
    return [capture_status(), output + capture_stderr()]
end

result = compile(["--target", "linux-x86_64-gnu", "--system-bindings", root + "/sys", root + "/app/main.lsl", root + "/m1"])
print "system binding compiles:", result[0], capture(root + "/m1", []).strip()
result = compile(["--target", "linux-x86_64-gnu", root + "/app/main.lsl", root + "/m2"])
print "missing without directory:", result[0] != 0, result[1].find("demo_bind") >= 0
call writefile(root + "/app/demo_bind.lsl", "function pid():\n    return \"local shadow\"\nend\n")
result = compile(["--target", "linux-x86_64-gnu", "--system-bindings", root + "/sys", root + "/app/main.lsl", root + "/m3"])
print "system binding before local file:", result[0], capture(root + "/m3", []).strip()
result = compile(["--target", "linux-x86_64-gnu", root + "/app/main_raw.lsl", root + "/m4"])
print "untrusted local C call:", result[0] != 0, result[1].find("unsafe operation outside an unsafe block") >= 0
result = compile([root + "/app/internal.lsl", root + "/m5"])
print "internal-abi outside:", result[0], result[1].find("warning[W3001]") >= 0, capture(root + "/m5", []).strip()
result = compile(["--system-bindings", root + "/sys", root + "/sys/internal.lsl", root + "/m6"])
print "internal-abi in system directory:", result[0], result[1].find("W3001") >= 0, capture(root + "/m6", []).strip()
result = compile(["--system-bindings", root + "/app/../sys/", root + "/sys/../sys/internal.lsl", root + "/m7"])
print "normalized paths:", result[0], result[1].find("W3001") >= 0
result = compile(["--system-bindings"])
print "missing directory argument:", result[0]
call writefile(root + "/app/imod.lsl", "# lsl: internal-abi\nfunction value():\n    return 7\nend\n")
call writefile(root + "/app/use_imod.lsl", "load imod\nprint imod.value()\n")
result = compile([root + "/app/use_imod.lsl", root + "/m8"])
print "ignored module header:", result[0], result[1].find("warning[W3002]") >= 0, capture(root + "/m8", []).strip()
call writefile(root + "/app/abi_json.lsl", "# lsl: internal-abi\nload json\nprint json.encode([0, 1])\n")
lsl_output = capture("./lsl", ["compile", root + "/app/abi_json.lsl", root + "/m9"])
print "lsl compile honours header:", capture_status(), capture_stderr().find("W3001") >= 0, capture(root + "/m9", []).strip()
