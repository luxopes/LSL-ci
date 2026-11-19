#!/usr/bin/env python3
"""Povinná kontrola vydání: diferenciál proti referenčnímu překladači.

Testy z TESTS přeloží referenčním překladačem (výchozí 0.10.10 z
build/dist10) i kandidátem (./compiler/lslc), spustí je a porovná výstupy
řádek po řádku. Smí se lišit jen řádky z tests/differential_allowed.json
(záměrné opravy s důvodem). Výstup kandidáta musí být shodný s uloženým
tests/X.out (ten běží i v tests/lsl-test qbe a v balících cílů).

Vznik: 0.10.11 (optimalizace Floatů) zavedla dvě chyby, které sada testů
nezachytila (LSL-RT-01 %/// a ^ s Floatem). Do stabilního LuxOS se vydává
jen s touto kontrolou; nový případ = rozšíření testu, ne změna reference.

Použití: python3 tools/release/differential_check.py [--reference LSLC]
"""
import argparse, json, pathlib, subprocess, sys, tarfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
TESTS = [
    "float_numeric_leaf_conformance",
    "differential_int_conformance",
    "differential_equal_conformance",
    "float_divmod_local_conformance",
    "float_unboxed_conformance",
]


def reference_compiler(work):
    archive = ROOT / "build/dist10/lsl-0.10.10-linux-x86_64.tar.gz"
    target = work / "reference"
    compiler = target / "lsl-0.10.10/bin/lslc"
    if not compiler.exists():
        if not archive.exists():
            sys.exit(f"reference archive missing: {archive} (use --reference)")
        target.mkdir(parents=True, exist_ok=True)
        with tarfile.open(archive) as tar:
            tar.extractall(target, filter="data")
    return compiler


def build_and_run(compiler, source, binary):
    built = subprocess.run([str(compiler), str(source), str(binary)], cwd=ROOT, capture_output=True, text=True, timeout=600)
    if built.returncode != 0:
        sys.exit(f"{compiler}: compile {source.name} failed: {(built.stdout + built.stderr)[-600:]}")
    ran = subprocess.run([str(binary)], cwd=ROOT, capture_output=True, text=True, timeout=300)
    return ran.returncode, ran.stdout


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--reference")
    parser.add_argument("--candidate", default=str(ROOT / "compiler/lslc"))
    args = parser.parse_args()
    work = ROOT / "build/differential"
    work.mkdir(parents=True, exist_ok=True)
    reference = pathlib.Path(args.reference).resolve() if args.reference else reference_compiler(work)
    allowed = json.loads((ROOT / "tests/differential_allowed.json").read_text())["allowed"]
    failures = 0
    for name in TESTS:
        source = ROOT / "tests" / (name + ".lsl")
        ref_status, ref_out = build_and_run(reference, source, work / (name + ".ref"))
        new_status, new_out = build_and_run(pathlib.Path(args.candidate).resolve(), source, work / (name + ".new"))
        expected = (ROOT / "tests" / (name + ".out")).read_text()
        problems = []
        if ref_status != 0 or new_status != 0:
            problems.append(f"exit status reference {ref_status}, candidate {new_status}")
        if new_out != expected:
            problems.append("candidate output differs from tests/" + name + ".out")
        ref_lines = ref_out.split("\n")
        new_lines = new_out.split("\n")
        if len(ref_lines) != len(new_lines):
            problems.append(f"line count reference {len(ref_lines)}, candidate {len(new_lines)}")
        used = 0
        for ref_line, new_line in zip(ref_lines, new_lines):
            if ref_line == new_line:
                continue
            case = ref_line.split(" ")[0]
            if any(a["test"] == name and a["case"] == case and a["candidate"] == new_line for a in allowed):
                used += 1
                continue
            problems.append(f"case {case}: reference {ref_line!r}, candidate {new_line!r}")
        cases = len([l for l in ref_lines if l])
        if problems:
            failures += 1
            print(f"FAIL {name}: " + "; ".join(problems[:20]))
        else:
            print(f"ok   {name}: {cases} lines, {used} allowed differences")
    if failures:
        sys.exit(f"differential check failed in {failures} test(s)")
    print("differential check passed")


if __name__ == "__main__":
    main()
