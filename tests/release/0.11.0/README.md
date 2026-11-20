# LSL 0.11.0 — release evidence

Balík WP-0 pro LuxOS 1.1.0 (desktop na Waylandu): systémové bindingy,
uvolňování záznamů zpětných volání, `wl_listener`, hlídání hlavního vlákna
a měření pauz GC. Schváleno vlastníkem: body 1–4, u bodu 1 jen varování.

## Změny (úplný seznam)

| Soubor | Změna |
|---|---|
| `compiler/pure/linker.lsl` | adresáře systémových bindingů, jejich moduly trusted a hledané před místními; varování W3001 pro `internal-abi` mimo povolené cesty; normalizace cest |
| `compiler/pure/lslc_qbe.lsl`, `compiler/pure/cli.lsl` | volba `--system-bindings DIR` (lslc, lsl compile); W3001 i pro hlavní program |
| `stdlib/glib.lsl` | `record_free`, `record_count`, `callback_destroy`, `listener_new`/`listener_free`, hlídání vlákna v `dispatch`; `handlers` zůstává seznamem |
| `runtime/arch/linux_gnu_x86_64.S` | trampolíny `lsl_arch_listener`, `lsl_arch_destroy`, slot `lsl_arch_destroy_slot` |
| `tests/gnu/callback_lifecycle_conformance` | nový test |
| `tests/compiler/system_bindings_conformance` | nový test (v `lsl-test qbe`) |
| `tools/bench/gc_pause.lsl` | měření pauzy GC |
| verze | 0.10.15 → 0.11.0 |

## Ověření

- `callback_lifecycle_conformance`: 10⁶ cyklů create/free, RSS ±1 MiB a
  počet záznamů stabilní (celý test pod 0,6 s); destroy-notify pro
  `g_idle_add_full` a `g_timeout_add_full` + `g_source_remove`; dva
  `wl_listener` na skutečném libwayland-server 1.26
  (`wl_signal_emit_mutable`), odpojení jednoho, prázdný seznam po uvolnění;
  zpětné volání z `thread_spawn` vlákna skončí stavem 134 s hláškou.
- `system_bindings_conformance`: na 0.10.15 selže, na 0.11.0 projde.
- Kompatibilita: `glib.handlers` zůstal seznamem kvůli `luxos_glib.track`
  (`glib.handlers.pop()`) a Icon Studiu (`copy`/`remove`). První návrh se
  slovníkem by tento kód rozbil a převzaté záznamy by nikdy neuvolnil;
  zjištěno čtením kódu LuxOS před vydáním.
- Pauzy GC (`tools/bench/gc_pause.lsl`, x86_64): 5 000 živých objektů 0,2 ms,
  50 000 1,7 ms, 500 000 22 ms, 2 000 000 91 ms. Po špičce 127 MiB jsou
  alokace ~10× pomalejší (0,4 s → 4,1 s na 2 miliony); 0.10.10 stejně.
- `differential_check.py` s vydaným překladačem: 5 testů, 2492 řádků,
  jediná povolená odchylka (0.10.12 `in`).
- `build.json`: `build_release.py` se `--seed`, frontend i backend fixed point
  bajtově shodné. Runtime 12 cílů dvakrát, bajtově shodný.
- Úplná sada `tests/lsl-test qbe ./compiler/lslc` prošla (po obnovení
  manuálu). Bundly (`-j 1`): `linux-x86_64-gnu` 140 ze 141 (jediné selhání
  `gio_conformance` je prostředí stroje); `wasm32-wasi` 105 ze 105.
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS, podpis
  kanálu `lsl update`; trampolíny jsou jen pro `linux-x86_64-gnu`.
