# Release LSL 0.10.11

Vydáno 18. 11. 2026. Backend LuxIR 0.4.4 (zdroj beze změny, binárka
přeložená novým překladačem).

Výkonové vydání. Profil průhledných GTK aplikací LuxOS ukázal, že při
kreslení a pohybu oken rozhoduje GTK a cairo (kód LSL kolem 3 % CPU), ale
výpočty po pixelech v LSL (materiál skla, pozadí Hledání, `glass_extremes`)
byly pomalé, protože každé Float, Bool a menší Int na veřejné hranici
`Any` byl objekt na haldě. Jazyk ani výstupy programů se nemění.

## Překladač

- **Lokální Float bez objektu:** lokální proměnná funkce se statickým typem
  Float, kterou funkce váže jen jednoduchým přiřazením Float hodnoty, má
  hodnotu v proměnné Float64 a líně vytvořený box (nejvýš jeden po každém
  přiřazení, až když hodnota opustí numerický výraz). `f = f + 1.5`
  24 → 1 ns, `f + Float(i) * 0.5` 90 → 1 ns.
- **Desetinné literály** jsou objekty vytvořené jednou při startu
  (`lsl_init_literals`, sloty za globály jako literály String).
- **Numerický strom** (`+ - * /`) přijímá jako list libovolný staticky
  číselný výraz a `Float(Int výraz)` převede přímo (`itof`).
- **Float op Any** (`+ - * /`): když je `Any` za běhu Float nebo Int/Bool,
  počítá se přímo; jinak původní cesta včetně chybových hlášek.
  `f + w[i]` 265 → 33 ns.
- **Bool `and`/`or` Bool** dává Bool bez boxů (dřív dva `box_bool`).

## Runtime

- Sdílené neměnné boxy pro Int −256..1023, `True`, `False` a `None`
  (tabulka mimo haldu, kořen GC). Dosud každé předání Int/Bool/None do
  `Any` alokovalo 56 B.
- `float_accumulate` vrací nový objekt (Float je teď sdílený a neměnný).
- **GC: méně falešně živých objektů.** Konzervativní sken zásobníku
  procházel i rámec samotného `gc()`: buffer uložených registrů
  (vrstva architektury zapíše jen své registry, wasm32 žádné), buffer
  výsledku sweepu a na wasm32 kilobajty nezapsaných slotů rámce nesly staré
  ukazatele z dřívějších volání, takže mrtvé objekty přežily sběr. Sběr
  teď běží v rámci pod skenovanou oblastí, buffery jsou vynulované a před
  sběrem se vynuluje 2 KiB mrtvého zásobníku pod vstupem. Na wasm32 se to
  projevilo při testu `gc_stress_conformance` (cykly se neuvolnily); test
  teď tvoří odpad ve funkcích, protože dočasná hodnota živého rámce
  nejvyšší úrovně smí objekt držet (konzervativní GC).

## Výsledky (x86_64, ns na iteraci, 0.10.10 → 0.10.11)

| Smyčka | 0.10.10 | 0.10.11 |
|---|---|---|
| `f = f + 1.5` | 24 | 1 |
| `f = f + Float(i) * 0.5` | 90 | 1 |
| `f = f + w[i % 3]` (List) | 265 | 33 |
| `rgb[0] = rgb[0] + 1.5` | 284 | 30 |
| `f + max(0.0, min(0.5, 0.25))` | 112 | 33 |

LuxOS: `luxos_glass.load_panel_material` 233 → 72 ms,
`luxos-glass-image` 512 → 365 ms (stejný PNG), `glass_extremes` 2×.
Aplikace, kde rozhoduje GTK/cairo (Hodiny), beze změny.

## Ověření

Podrobnosti v `tests/release/0.10.11/README.md`.
