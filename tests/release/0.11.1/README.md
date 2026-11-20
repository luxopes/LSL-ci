# LSL 0.11.1 — release evidence

Rozpočet automatického GC po špičce živých dat, zpřesněné W3001, poznámka
o 0/None ve vnitřní ABI. Schválil vlastník („Udělej jak uznáš za vhodné“).

## Změny (úplný seznam)

| Soubor | Změna |
|---|---|
| `runtime/gc.lsl` | sweep počítá velikost haldy malých bloků a celé haldy; `update_budget`: rozpočet aspoň polovina haldy malých bloků, když dva sběry po sobě halda nevyrostla a nová paměť byla nejvýš osmina alokací |
| `runtime/heap.lsl` | počítadlo nové paměti (`fresh_allocated`, `rt_runtime_take_fresh`); opětovné použití velkého bloku se počítá jako nová paměť |
| `compiler/pure/linker.lsl` | nápověda W3001 o 0/None |
| `tests/gc_budget_conformance` | nový test |
| verze | 0.11.0 → 0.11.1 |

## Jak se došlo k podmínkám

Varianta jen „aspoň polovina haldy“ zvětšila vrchol RSS u fragmentujících
vzorů (rostoucí String 10,5 → 42 MB, souhrnný test 22 → 113 MB). Postupně
přibyly podmínky: velké bloky se do haldy pro rozpočet nepočítají, růst
haldy vypne rozpočet podle haldy, měří se podíl nové paměti a opětovné
použití velkých bloků (vrácené stránky) se počítá jako nová paměť. Výsledek:

| Scénář | 0.11.0 | 0.11.1 |
|---|---|---|
| 2 M krátkých alokací po špičce 127 MiB | 4,4 s | 0,6–0,8 s |
| vrchol RSS téhož programu | 131 MiB | 131 MiB |
| rostoucí String (200 000×), vrchol RSS | 10,5 MB | 18 MB |
| rostoucí seznamy / smíšené Stringy, vrchol RSS | 15 / 3,1 MB | 15 / 3,1 MB |
| překlad překladače: čas / vrchol RSS | 5,5 s / 201 MB | 5,5 s / 201 MB |

## Ověření

- `gc_budget_conformance`: starý runtime selže (alokace po špičce ~10×
  pomalejší), nový projde; projde i na wasm32.
- `differential_check.py` s vydaným překladačem: 5 testů, 2492 řádků,
  jediná povolená odchylka (0.10.12 `in`).
- `build.json`: `build_release.py` se `--seed`, frontend i backend fixed point
  bajtově shodné. Runtime 12 cílů dvakrát, bajtově shodný.
- Úplná sada `tests/lsl-test qbe ./compiler/lslc` prošla (po obnovení
  manuálu). Bundly (`-j 1`): `linux-x86_64-gnu` 141 ze 142 (jediné selhání
  `gio_conformance` je prostředí stroje); `wasm32-wasi` 106 ze 106.
- První běh sady zastavil nedostatek paměti způsobený cizím procesem
  (`calc-test` z LuxOS, 8 GB); po jeho ukončení sada prošla celá.
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS; dlouhodobé
  měření RSS skutečného shellu LuxOS.
