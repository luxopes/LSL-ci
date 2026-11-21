# LSL 0.11.2: release evidence

Opravy nálezů z převodu LuxOS na 0.11.1 a z ověřování dokumentace LuxOS.
Schválil vlastník („Oprav vše a pak to vydej včetně webu“).

## Změny (úplný seznam)

| Soubor | Změna |
|---|---|
| `compiler/pure/semantic.lsl` | rozcestníky metod (`add_method_dispatchers`, `method_target`, `class_id`); návratový typ volání metody podle rozcestníku |
| `compiler/pure/frontend.lsl` | `semantic.analyze(..., method_dispatch=True)` (přímý backend bez rozcestníků) |
| `compiler/pure/validation.lsl` | metoda více tříd bez známé třídy přes `__lsldispatchany__`; builtin `__lsl_instance_class`; chyba „module has no function“ |
| `compiler/pure/qbe_emit.lsl` | `instance_new` s číslem třídy, cíl metody přes rozcestník, kontrola volané hodnoty (`callable_address`), klíč slovníku List/Dictionary/Set, `print` jako `print_line` |
| `runtime/dict.lsl` | slovník 64 B s číslem třídy na +56, `rt_runtime_instance_new`, `rt_runtime_instance_class`, `rt_runtime_mutable_key` |
| `runtime/core.lsl` | `rt_runtime_callable_address` |
| `runtime/numbers.lsl`, `runtime/io.lsl` | `rt_runtime_print_line` (jeden `write()` do 4 KiB, při bufferu beze změny), `rt_runtime_stdout_buffered` |
| `runtime/lists.lsl` | `dynamic_set`: měnitelný klíč slovníku je TypeError |
| `compiler/pure/dynamic_stdlib.lsl` | `__lsl_rang_list` bez přetečení u kraje Int64; nápověda `compile` |
| `compiler/pure/linker.lsl` | `W3002` pro hlavičku v načteném modulu programu bez ní |
| `compiler/pure/cli.lsl` | `lsl compile` / `lsl SOUBOR` dodrží `# lsl: internal-abi` (v sandboxu chyba); usage s `--system-bindings` |
| `stdlib/glib.lsl` | obaly zdrojů a `signal_connect` s `callback_destroy`; `record_free` bez indexu 0 (vnitřní ABI) |
| testy | nové `method_dispatch`, `callable_value`, `dict_key_rang`; doplněné `gnu/callback_lifecycle`, `compiler/system_bindings`; `float_unboxed_conformance.out` (pořadí výpisu, viz níže) |
| verze | 0.11.1 → 0.11.2 |

## Záměrná změna výstupu

`print a, f()`, kde `f` sama tiskne: dřív se vypsalo `a ` a pak výstup `f`
doprostřed řádku. Teď se vyhodnotí všechny argumenty a řádek se zapíše
celý (stejně jako v Pythonu). Jediný dotčený test je
`float_unboxed_conformance`, odchylka je v `tests/differential_allowed.json`.

## Ověření

- Nové testy na 0.11.1 selžou: `method_dispatch` se nepřeloží, `callable_value`
  skončí signálem 11, `dict_key_rang` se zacyklí v `rang`.
- `differential_check.py` proti 0.10.10: 5 testů, 3 povolené odchylky
  (0.10.12 `in`, 2× pořadí výpisu `print`).
- `build.json`: `build_release.py --seed`, frontend i backend fixed point.
  Kvůli změně generovaného kódu bylo semínkem napřed `frontend3` prvního
  průchodu. Runtime 12 cílů dvakrát, bajtově shodný. Pomocný runtime
  nástrojů sestavení (`build/runtime/bootstrap.o`) obnoven na nový runtime
  (`print_line`).
- Úplná sada `tests/lsl-test qbe ./compiler/lslc` (s `LUXIR_SOURCE`) prošla.
- Bundly (`-j 1`):
  - `linux-x86_64-gnu` 141 ze 142 (jediné selhání `gio_conformance` je
    prostředí stroje); první běh odhalil `record_free` s indexem 0 ve
    vnitřní ABI (`abi_0107_conformance`), opraveno;
  - `wasm32-wasi` 108 ze 108.
- GLib: 1000 skončených, 1000 odebraných a 500 idle zdrojů nechá 0 záznamů
  (0.11.1: 2501).
- Dva procesy po 20 000 řádcích do jedné roury: 0.11.1 proložilo 3 řádky,
  0.11.2 žádný.
- Rychlost: volání přepsané metody asi o 30 % pomalejší (rozcestník, ~37 ns),
  metody bez přepisu beze změny (5 M volání: 1,1 s → 1,5 s, správný výsledek;
  0.11.1 počítalo špatně).
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS.
