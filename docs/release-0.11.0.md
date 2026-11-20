# Release LSL 0.11.0

Vydáno 20. 11. 2026. Backend LuxIR 0.4.4 (beze změny).

Nové funkce pro LuxOS 1.1.0 (desktop na Waylandu, balík WP-0): systémové
bindingy, uvolňování záznamů zpětných volání, `wl_listener` a hlídání
hlavního vlákna. Jazyk ani výstupy existujících programů se nemění. Jediná
nová zpráva je varování `W3001` (viz bod 1).

## Co se změnilo

1. **Systémové bindingy** (`compiler/pure/linker.lsl`, `lslc_qbe.lsl`,
   `cli.lsl`). Modul nalezený v `<prefix>/lib/lsl/system/` (instalace) nebo
   v adresáři z nové volby `--system-bindings DIR` (`lslc` i `lsl compile`,
   opakovatelná) je důvěryhodný jako vestavěná stdlib: smí volat C
   i z veřejného programu. Hledá se hned po vestavěných modulech, takže
   ho stejnojmenný místní soubor nezastíní. Hlavička `# lsl: internal-abi`
   mimo strom zdrojů LSL, instalovanou stdlib a systémové adresáře vypíše
   varování `W3001`; překlad pokračuje beze změny (chybou bude
   v dalším vydání). Cesty se porovnávají normalizované (bez `.` a `..`).
2. **`glib.record_free(záznam)`** uvolní záznam zpětného volání (dosud
   záznamy nikdy neubývaly), **`glib.callback_destroy()`** je
   `GDestroyNotify`, který záznam uvolní sám, a **`glib.record_count()`**
   vrací počet živých záznamů. `glib.handlers` zůstává seznamem se stejnou
   sémantikou (nový záznam na konci), aby fungoval kód, který si záznam
   bere přes `pop()` (`luxos_glib`).
3. **`glib.listener_new(f)` / `glib.listener_free(l)`**: `struct
   wl_listener` v paměti C se záznamem hned za structem. Nová trampolína
   `lsl_arch_listener` v `runtime/arch/linux_gnu_x86_64.S` zavolá `f(data)`
   pro signály wayland-server/wlroots `(listener, data)`. Druhá nová
   trampolína `lsl_arch_destroy` slouží `callback_destroy`.
4. **Hlídání hlavního vlákna** v `glib.dispatch`: zpětné volání z jiného
   vlákna, než které vytvořilo první záznam, vypíše `LSL callback from
   non-main thread` a ukončí proces (`abort`). Dřív by kód LSL běžel na
   cizím vlákně s nedefinovaným výsledkem.
5. **`tools/bench/gc_pause.lsl`**: měření pauzy GC (dokumentace
   v kapitole 11 manuálu).

## Co se ověřilo

- `tests/gnu/callback_lifecycle_conformance` (nový):
  - 10⁶ cyklů `record_new`/`record_free`: počet záznamů i RSS (±1 MiB)
    stabilní, celý test pod 0,6 s;
  - `g_idle_add_full` a `g_timeout_add_full` + `g_source_remove`
    s `callback_destroy`: záznam se uvolní;
  - dva `wl_listener` na skutečném `libwayland-server`
    (`wl_list_insert`, `wl_signal_emit_mutable`): emit, `listener_free`
    jednoho, druhý emit, prázdný seznam signálu po uvolnění;
  - zpětné volání z vlákna `thread_spawn`: proces skončí stavem 134
    (abort) s hláškou.
- `tests/compiler/system_bindings_conformance` (nový): binding se
  `--system-bindings` se přeloží a volá C, bez volby se nenajde, má přednost
  před místním souborem, místní modul s voláním C je chyba, `W3001` mimo
  povolené cesty a ne v systémovém adresáři, normalizované cesty.
  Na 0.10.15 test selže.
- Pauzy GC (x86_64): 5 000 živých objektů 0,2 ms, 50 000 1,7 ms,
  500 000 22 ms, 2 000 000 91 ms. Po jednorázové špičce (127 MiB) jsou
  alokace asi 10× pomalejší (halda se nezmenší a každý automatický úklid ji
  prochází celou). Stejně se chová 0.10.10; náprava (rozpočet podle
  velikosti haldy) je návrh na další vydání.
- Ostatní ověření v `tests/release/0.11.0/README.md`.

## Migrace (LuxOS)

- Bindingy `luxos_*.lsl`, které volají C, instalovat do
  `/usr/lib/lsl/system/`. Hlavičku `# lsl: internal-abi` lze odstranit.
- Při sestavení ze zdrojového stromu: `lslc --system-bindings
  packages/luxos-desktop/files/lsl ...` (nebo `lsl compile
  --system-bindings ...`).
- Dlouho běžící obsluhy: `glib.record_free`, nebo `glib.callback_destroy()`
  jako destroy-notify. Vlastní evidence přes `glib.handlers.pop()` funguje
  dál.

## Známá omezení

Beze změny proti 0.10.15. Popis C structů a cíl aarch64-gnu jsou odložené.
