# LSL 0.10.14 — release evidence

Jedna oprava (`^` s Floatem ve výrazu) a povinná diferenciální kontrola
vydání proti 0.10.10. Žádné optimalizace ani jiné změny chování.

## Změny (úplný seznam)

| Soubor | Změna |
|---|---|
| `compiler/pure/qbe_emit.lsl` | `floating()`: hodnota typu Any se převede za běhu (`coerce_float`), ne jako Int; vnitřní kód beze změny |
| `tools/release/differential_check.py` | nový: diferenciál proti 0.10.10 |
| `tests/differential_allowed.json` | nový: záměrné odchylky (1 položka, 0.10.12 `in`) |
| `tests/float_numeric_leaf_conformance` | nový test (378 řádků) |
| `tests/differential_int_conformance` | nový test (1451 případů, 15 funkcí kvůli limitu wasm) |
| `tests/test_runner.lsl` | čtyři diferenciální testy v `boundary_tests` (běží v `lsl-test qbe`) |
| `compiler/README.md` | postup vydání: `differential_check.py` povinný |
| verze | 0.10.13 → 0.10.14 (cli, dynamic_stdlib, install, lux, testy, docs) |

## Ověření

- Hlášení od agenta LuxOS (hypotéka v LuxAI `rich_expr`) reprodukováno na
  0.10.12 i 0.10.13: `1.0 / (2.0 ^ 3)` = `3.918631892537647e-14`. Na 0.10.10
  a 0.10.14 je výsledek `0.125`.
- `float_numeric_leaf_conformance` na 0.10.13: 41 odlišných řádků, všechny
  `^` s Floatem; na 0.10.14 shodný s 0.10.10.
- `differential_check.py` s vydaným překladačem: 4 testy, 2001 řádků
  výstupu, jediná povolená odchylka (`(1, 2) in lst`, 0.10.12). Na 0.10.13
  kontrola selže (`float_numeric_leaf_conformance`), chybu tedy zachytí.
- `build.json`: `build_release.py` se `--seed`, frontend i backend fixed point
  bajtově shodné. Runtime 12 cílů přeložený dvakrát, bajtově shodný a beze
  změny proti 0.10.13.
- První běh bundlu wasm odhalil, že monolitní `differential_int_conformance`
  překročí limit V8 na lokální proměnné ve funkci („local count too large“).
  Test je rozdělený na 15 funkcí se stejným výstupem (ověřeno na 0.10.10).
  Limit wasm sám je stará vlastnost backendu, ne regrese.
- Úplná sada `tests/lsl-test qbe ./compiler/lslc` prošla (i po obnovení
  manuálu). Bundly: `wasm32-wasi` 104 ze 104; `linux-x86_64-gnu` 138 ze 139
  (jediné selhání `gio_conformance` „Features is a list“ je prostředí stroje
  jako u předchozích vydání).
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS, podpis
  kanálu `lsl update`.
