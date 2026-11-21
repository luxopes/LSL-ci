# Release LSL 0.11.2

Vydáno 21. 11. 2026. Backend LuxIR 0.4.4 (beze změny).

Opravy chyb nalezených při převodu LuxOS na 0.11.1 a při ověřování
dokumentace LuxOS. Jediná změna chování existujících programů je oprava
volání přepsaných metod (bod 1).

## Co se změnilo

1. **Volání metod podle třídy za běhu** (`compiler/pure/semantic.lsl`,
   `validation.lsl`, `qbe_emit.lsl`, `runtime/dict.lsl`).
   - Slovník instance nese číslo třídy (+56; obyčejný slovník 0, všechny
     slovníky mají nově 64 bajtů).
   - Pro metodu, kterou některý potomek přepisuje, frontend přidá
     rozcestník: `__lsldispatch__T__m` pro přijímač třídy T,
     `__lsldispatchany__m` pro přijímač bez známé třídy, když metodu má víc
     tříd. Rozcestník podle čísla třídy zavolá správnou metodu.
   - Dřív se metoda vybírala jen podle statického typu: metoda předka
     volající `self.m()` tiše volala `m` předka místo přepsané metody
     potomka. `x.m()` bez známé třídy u metody více tříd byla chyba
     (`AttributeError` nebo E2001).
   - Metody bez přepisu, `origin.m()` a konstruktory se volají přímo jako
     dřív. Přepis s jiným počtem parametrů dá při volání přes rozcestník
     `TypeError`.
   - Přímý backend (`lslc-direct`) rozcestníky nepoužívá.
2. **Volání hodnoty, která není funkce** (`qbe_emit.lsl`,
   `runtime/core.lsl`): `TypeError: called value is not a function`. Dřív
   skok na nesmyslnou adresu a pád procesu (signál 11), který `try`
   nezachytil.
3. **GLib** (`stdlib/glib.lsl`): `timeout_add`, `timeout_add_seconds`,
   `idle_add`, `fd_add`, `unix_signal_add`, `spawn_watched`, varianty
   `*_full` a `signal_connect` (tedy i `gtk.connect`, `gtk.timeout_add`,
   `gtk.idle_add`) předávají `callback_destroy`. Záznam zpětného volání
   zmizí, když zdroj skončí nebo se spojení zruší. Dřív zůstával navždy.
4. **`print` jedním zápisem** (`qbe_emit.lsl`, `runtime/numbers.lsl`,
   `runtime/io.lsl`): řádek do 4 KiB jde jedním `write()`. Dva procesy se
   sdíleným stdout ho už neproloží. Při výstupu do souboru (buffer) se nic
   nemění.
5. **`# lsl: internal-abi`:**
   - `lsl compile` a `lsl SOUBOR` hlavičku dodrží jako `lslc`:
     důvěryhodný režim, vnitřní ABI, W3001 (`compiler/pure/cli.lsl`).
     V sandboxu je hlavička chyba.
   - Hlavička v načteném modulu programu bez ní dá varování `W3002`
     (`linker.lsl`). Dřív se mlčky nepoužila.
   - `lsl help` a `lsl help compile` uvádějí `--target`
     a `--system-bindings`.
6. **Drobnosti:**
   - Měnitelná kolekce (List, Dictionary, Set) jako klíč slovníku dá
     `TypeError` i tehdy, když se typ pozná až za běhu (`dictionary_key`,
     `rt_runtime_dynamic_set`).
   - `rang(...)` jako List u kraje Int64 skončí (dřív `MemoryError` po
     přetečení).
   - Neexistující funkce modulu: „module has no function X“ místo
     vnitřního jména `@lsl_module_N@X`.
   - Manuál: přednost unárního mínus před `^`, `help()` u neznámého
     tématu, počáteční rozpočet GC 2 MiB.

## Co se ověřilo

- Nové testy, na 0.11.1 všechny selžou:
  - `tests/method_dispatch_conformance`;
  - `tests/callable_value_conformance`;
  - `tests/dict_key_rang_conformance`;
  - doplněný `tests/gnu/callback_lifecycle_conformance` (1000 skončených,
    1000 odebraných a 500 idle zdrojů: 0 záznamů; 0.11.1 nechalo 2501);
  - doplněný `tests/compiler/system_bindings_conformance` (W3002, `lsl
    compile` s hlavičkou dá `[null,1]`).
- Dva procesy po 20 000 řádcích do jedné roury: 0.11.1 proložilo 3 řádky,
  0.11.2 žádný.
- Ostatní ověření v `tests/release/0.11.2/README.md`.

## Známá omezení

Beze změny proti 0.11.1.
