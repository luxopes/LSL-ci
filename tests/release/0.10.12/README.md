# LSL 0.10.12 — release evidence

Bezpečnostní a opravné vydání podle externí kontroly kódu (dva seznamy
nálezů předané správcem LuxOS).

## Nálezy a regresní testy

Každý test na 0.10.10/0.10.11 selže (ověřeno), na 0.10.12 projde.

| Nález | Verdikt | Test |
|---|---|---|
| tls.client bez server_name při verify_system | skutečný, opraveno | `tests/gnu/tls_conformance` (+2 řádky) |
| accept() přechodná chyba ukončí server | skutečný, opraveno | bez testu (simulace ECONNABORTED/EMFILE) |
| slowloris, neomezené tělo | skutečný, opraveno | `tests/httpserver_conformance` (výchozí strop, pomalá hlavička → 408 do 15 s) |
| mDNS bez kontroly zdroje | skutečný, opraveno | `tests/gnu/mdns_conformance` (+2 řádky) |
| UTF-8 čtení za konec | skutečný, opraveno | `tests/utf8_invalid_conformance` (stará verze četla nuly za koncem) |
| os.which z cwd | částečně (POSIX), zpřísněno | `tests/os_which_path_conformance` |
| kvadratický dict delete | skutečný, zmírněno (1,9×) | `tests/dict_delete_conformance` (náhodné mazání, výstup spočtený Pythonem) |
| float_matmul přetečení | skutečný, opraveno | `tests/float_matmul_overflow_conformance` (stará verze exit 139) |
| `in` jiná rovnost než == | skutečný (širší: i 2 in [2.0]), opraveno | `tests/numeric_exact_conformance` |
| range u Int64 max | skutečný, opraveno | `tests/numeric_exact_conformance` (stará verze zamrzne) |
| Int vs Float přes double | skutečný, opraveno | `tests/numeric_exact_conformance` |
| registr přepíše stdlib | skutečný, opraveno (podpis indexu ne) | `tests/test_runner.lsl` (instalace `tls` odmítnuta) |
| hluboká rekurze SIGSEGV | skutečný, odloženo | — |
| manifest update bez expirace | skutečný, odloženo (kanál 0.10.6 bez klíče) | — |

## Ověření

- `build.json`: `build_release.py` se `--seed` mezistupně (nové generování
  kódu: přesné porovnání Int/Float, `in`, `range`, `for` přes String),
  frontend i backend fixed point bajtově shodné. Runtime 12 cílů přeložený
  dvakrát, bajtově shodný.
- Úplná sada `tests/lsl-test qbe ./compiler/lslc` prošla (před i po
  obnovení manuálu). Bundly: `wasm32-wasi` 99 z 99; `linux-x86_64-gnu`
  133 ze 134 (jediné selhání `gio_conformance` „Features is a list“ je
  prostředí stroje jako u předchozích vydání).
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS, podpis
  kanálu `lsl update`.
