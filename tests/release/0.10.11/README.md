# LSL 0.10.11 — release evidence

Výkonové vydání (lokální Float bez objektů, sdílené literály a boxy,
Float op Any, Bool and/or) a oprava falešně živých objektů v GC.

## Jak se hledalo úzké hrdlo

- Průhledné GTK aplikace LuxOS (Hodiny, Ovládací centrum, Hledání)
  profilované vlastním vzorkovacím profilerem (SIGPROF přes LD_PRELOAD;
  perf ani valgrind na stroji nejsou) na Xvfb s xfwm4 a kompozitorem.
  Při pohybu a změně velikosti okna je LSL kód kolem 3 % CPU, zbytek
  GTK/cairo. Pomalé byly výpočty po pixelech v LSL
  (`luxos_glass.load_panel_material`, `glass_extremes`,
  `luxos-glass-image`).
- Symbolizovaná binárka: LIR z `LSL_BACKEND` obalu, `luxir -t amd64_sysv`
  do assembleru, `gcc -nostartfiles` s `runtime-linux-x86_64-gnu.o`.
  Profil ukázal alokaci (`rt_runtime_alloc_kind`, sweep) z boxů Float,
  Int/Bool/None a dynamického `__lsl_public_add` (sám boxoval Bool
  v `or`).

## Ověření

- `build.json`: `build_release.py` se `--seed` mezistupně (nové generování
  kódu), frontend i backend fixed point bajtově shodné; druhý build po
  opravě GC bez seedu, opět fixed point. Runtime 12 cílů přeložený dvakrát
  finálním překladačem, bajtově shodný. LuxIR zdroj beze změny (binárka
  přeložená novým překladačem).
- Úplná sada `tests/lsl-test qbe ./compiler/lslc` prošla (i po obnovení
  manuálu). Bundly: `wasm32-wasi` 95 z 95; `linux-x86_64-gnu` 128 ze 129
  (jediné selhání `gio_conformance` „Features is a list“ je prostředí
  stroje jako u 0.10.6–0.10.10).
- Nový test `tests/float_unboxed_conformance`: očekávaný výstup vytvořil
  překladač 0.10.10; pokrývá lokální Floaty, literály, Float op Any
  (Float/Int/Bool/String/None/List včetně chybových hlášek), dělení nulou,
  zkrat `and`/`or`, sdílené boxy na hranicích −257/−256/1023/1024 a GC.
- `gc_stress_conformance` na wasm32 s novým runtime selhal (mrtvé cykly
  přežily `gc()`). Diagnostika značek po skupinách kořenů ukázala kořeny
  na zásobníku: nezapsané sloty rámce `rt_runtime_gc` (buffer registrů,
  na wasm32 kilobajty) a dočasná hodnota rámce nejvyšší úrovně. Oprava
  v runtime (sběr v rámci pod skenem, vynulované buffery, 2 KiB mrtvého
  zásobníku); test tvoří odpad ve funkcích. Prochází se starým i novým
  runtime na wasm32 i nativně.
- Měření (x86_64, ns/iteraci, 0.10.10 → 0.10.11): `f = f + 1.5` 24 → 1,
  `f + Float(i) * 0.5` 90 → 1, `f + w[i % 3]` 265 → 33, `rgb[0] += 1.5`
  284 → 30, Float min/max 112 → 33. LuxOS: materiál skla 233 → 72 ms,
  `luxos-glass-image` 512 → 365 ms (PNG bajtově shodný), Hodiny beze
  změny (GTK/cairo).
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS, podpis
  kanálu `lsl update`.
