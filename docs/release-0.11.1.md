# Release LSL 0.11.1

Vydáno 20. 11. 2026. Backend LuxIR 0.4.4 (beze změny).

Rozpočet automatického GC po špičce živých dat, zpřesněné varování W3001
a poznámka o 0/None ve vnitřní ABI. Jazyk ani výstupy programů se nemění.

## Co se změnilo

1. **Rozpočet GC** (`runtime/gc.lsl`, `runtime/heap.lsl`). Dosud byl
   rozpočet mezi automatickými sběry 3× živá data, nejméně 2 MiB. Sweep ale
   prochází všechny bloky haldy, i volné, a halda se po špičce nezmenší. Po
   jednorázové špičce (127 MiB živých dat, pak uvolněných) proto každý sběr
   po 2 MiB procházel 127 MiB a alokace byly trvale ~10× pomalejší.
   - Nově je rozpočet aspoň polovina haldy malých bloků (pod 32 KiB), pokud
     dva sběry po sobě splnily obě podmínky:
     - halda nevyrostla;
     - nová paměť (bloky ne z volných seznamů a opětovně použité velké
       bloky, které vrátily stránky jádru) tvořila nejvýš osminu alokací.
   - Jinak platí dosavadní rozpočet podle živých dat. Varianta bez těchto
     podmínek zvětšila vrchol RSS při rostoucím Stringu z 10,5 na 42 MB,
     proto podmínky vznikly.
2. **W3001** (`compiler/pure/linker.lsl`) v nápovědě uvádí, že vnitřní ABI
   má Int 0 a `None` jako stejné slovo (0 předaná `json` nebo `gio` je
   `null`). Manuál (gtk.md, systémové bindingy) to vysvětluje.

## Co se ověřilo

- `tests/gc_budget_conformance` (nový): alokace po špičce nejvýš 4× pomalejší
  než před ní. Starý runtime selže (asi 10×), nový projde (asi 1,3×).
- Měření (x86_64, `tools/bench/gc_pause.lsl` a vlastní scénáře):

  | Scénář | 0.11.0 | 0.11.1 |
  |---|---|---|
  | 2 M krátkých alokací po špičce 127 MiB | 4,4 s | 0,6–0,8 s |
  | vrchol RSS téhož programu | 131 MiB | 131 MiB |
  | rostoucí String (200 000×) vrchol RSS | 10,5 MB | 18 MB |
  | rostoucí seznamy, smíšené Stringy vrchol RSS | 15 / 3,1 MB | 15 / 3,1 MB |
  | překlad překladače: čas / vrchol RSS | 5,5 s / 201 MB | 5,5 s / 201 MB |
  | pauza gc() při 50 000 / 2 M živých objektů | 1,7 / 91 ms | 1,5–1,9 / 91–104 ms |

  Rostoucí String drží o ~7,5 MB víc: odpad malých bloků se znovu používá,
  sběr proto přijde později. Je to jediný naměřený nárůst paměti.
- Ostatní ověření v `tests/release/0.11.1/README.md`.

## Známá omezení

Beze změny proti 0.11.0.
