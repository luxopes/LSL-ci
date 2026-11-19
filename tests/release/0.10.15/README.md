# LSL 0.10.15 — release evidence

Jedna oprava (dynamické `==` Float proti Int 0/False) a rozšíření
diferenciální kontroly. Žádné optimalizace ani jiné změny chování.

## Změny (úplný seznam)

| Soubor | Změna |
|---|---|
| `compiler/pure/dynamic_stdlib.lsl` | `__lsl_equal`: `Int(int_side) = Int(...)` místo `__lsl_int_any(...)` (2 řádky) |
| `tests/differential_equal_conformance` | nový test (491 řádků, výstup z 0.10.10) |
| `tools/release/differential_check.py`, `tests/test_runner.lsl` | nový test v seznamu |
| verze | 0.10.14 → 0.10.15 |

## Ověření

- Hlášení od agenta LuxOS (LuxAI `test_safe_core` s 0.10.14). Minimální
  reprodukce (`if type(n) == "Int": print base == 0`) selže na 0.10.12–0.10.14,
  na 0.10.11 projde. Bisekce: chyba vznikla úpravou `__lsl_equal` v 0.10.12.
- `rich_expr.compute` hypotéky ve veřejném programu: 0.10.14
  `[None, 'invalid formula']`, 0.10.15 `[15921.801618684141, None]`
  (0.10.10 stejně).
- Test LuxAI s `# lsl: internal-abi` selže i na 0.10.10 (rozbalené Inty
  předané veřejnému modulu) a patří k opravě v LuxAI.
- `differential_check.py` s vydaným překladačem: 5 testů, 2492 řádků,
  jediná povolená odchylka (0.10.12 `in`). Vydaná 0.10.14 na
  `differential_equal_conformance` skončí chybou.
- `build.json`: `build_release.py` se `--seed`, frontend i backend fixed point
  bajtově shodné. Runtime 12 cílů dvakrát, bajtově shodný a beze změny.
- Úplná sada `tests/lsl-test qbe ./compiler/lslc` prošla (po obnovení
  manuálu). Bundly (`-j 1`): `wasm32-wasi` 105 ze 105; `linux-x86_64-gnu`
  139 ze 140 (jediné selhání `gio_conformance` je prostředí stroje).
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS, podpis
  kanálu `lsl update`.
