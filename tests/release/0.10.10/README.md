# LSL 0.10.10 — release evidence

Opravné vydání po cíleném hledání chyb.

## Jak se chyby hledaly

- Nezávislá kontrola diffu v0.10.8..v0.10.9 (samostatný agent bez znalosti
  mých předpokladů, s reprodukcí): 4 potvrzené chyby v rozmazání/sytosti
  (Float poloměr → zamrznutí, A8/RGB16 → SIGSEGV, obří poloměr → zamrznutí
  a černá, gfx maže alfu), 2 další (pixbuf RGBA tmaví okraje, přetečení
  sytosti); kontrola `//`/`%` na 90 dvojicích včetně INT64_MIN prošla.
- Všech 344 ukázek ```lsl z manuálu přeloženo; nalezeno: `call print(...)`
  nepřeložitelné (kap. 2 a 3), `from m load a, b` nepřeložitelné
  (kap. 3), identifikátor s diakritikou (kap. 4). Zbytek chyb byly útržky
  bez `load` nebo podpisy funkcí.
- Vestavěné funkce a metody z reference porovnány s chováním: chybí
  `round` (je jen `math.round`), `print(a, b)` tiskl n-tici místo
  argumentů, `lux.version` = "0.7.8".
- Ruční zkouška interaktivního vstupu: `input()` na konci vstupu vrací ""
  bez možnosti poznat konec (smyčka se zacyklí).

## Ověření

- `build.json`: `build_release.py` se `--seed` přechodového překladače
  (nové chování parseru), frontend i backend fixed point bajtově shodné;
  runtime 12 cílů stabilní; LuxIR 0.4.4 beze změny. Druhé kolo po úpravě: `print (…)` s mezerou zůstává výraz (test `collection_repr_conformance` to tak čeká).
- Nové testy: `tests/print_call_conformance`, `tests/lux_version_conformance`,
  `tests/gfx_blur_conformance`, `tests/gnu/pixels_conformance` (všechny
  repro z kontroly), rozšířený `tests/compiler/import_diagnostics_conformance`
  (E3003, víc jmen, žádné `@lsl_module` v chybě).
- Testy, které starou chybu `print(a, b)` měly zapsanou jako očekávaný
  výstup (`gtk/glib/gio_conformance.out`, `cli_cache_conformance`), jsou
  přepsané; rozdíl je jen ve formě výpisu (ověřeno diffem).
- Bundly: `wasm32-wasi` 92 z 92; `linux-x86_64-gnu` 125 ze 126 (jediné
  selhání `gio_conformance` „Features is a list“ je prostředí stroje jako
  u 0.10.6–0.10.9).
- gfx 0.10.10 přeložený a otestovaný (`gfx_blur_conformance`) i s LSL 0.10.6.
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS, podpis
  kanálu `lsl update`.

## Incident během hledání

Při zkoušení příkladů jsem spustil `examples/system_setup.lsl`, který bez
varování v kódu změnil hostname (na „luxos“) a systémové locale (C.UTF-8)
na stroji vydání; obojí je vrácené (hostname agent LuxOS, locale
`localectl set-locale LANG=en_US.UTF-8`). Příklad nyní bez `--apply` nic
nemění.
