# Release LSL 0.10.14

Vydáno 19. 11. 2026. Backend LuxIR 0.4.4 (beze změny).

Jen oprava jedné chyby a nová povinná kontrola vydání. Žádné optimalizace
ani jiné změny chování.

## Co se změnilo

1. **Oprava: `^` s Floatem ve výrazu** (chyba od 0.10.11). `1.0 / (2.0 ^ 3)`
   dalo `3.9e-14` místo `0.125`. Totéž platilo pro `(fl ^ 3) * 1.0`,
   `if (r ^ n) > 1.0` a uložení do lokální proměnné. Výsledek `^` má
   v překladači typ Any. Převod hodnoty na Float64 v číselném výrazu
   (`floating()` v `compiler/pure/qbe_emit.lsl`) bral každou hodnotu, která
   není Float, jako Int, takže z boxu Float vzal adresu objektu. Hodnota typu
   Any se teď převede za běhu (`coerce_float`); vnitřní kód překladače beze
   změny. Přes proměnnou typu Any výpočet fungoval i dřív, proto to šlo
   obejít.
2. **Povinná kontrola vydání: diferenciál proti 0.10.10**
   (`tools/release/differential_check.py`). Čtyři testy přeloží referenčním
   překladačem 0.10.10 i kandidátem a porovnají výstupy řádek po řádku.
   Odchylka je povolená jen u záměrné opravy uvedené s důvodem
   v `tests/differential_allowed.json`. Uložené výstupy běží i v `lsl-test
   qbe` a v balících cílů:
   - `float_numeric_leaf_conformance` (nový, 378 řádků): 34 vnitřních
     výrazů (všechny operátory včetně `^`, `%`, `//`; prvky seznamu
     a slovníku, atributy, funkce vracející Int i Float, abs/min/max,
     podmíněné výrazy) v 6 vnějších Float výrazech, v porovnáních
     a v lokálních proměnných, ve funkci i na nejvyšší úrovni;
   - `differential_int_conformance` (nový, 1451 případů): Int/Bool operace
     `+ - * // % & | << >> ^` s typovanými lokálními proměnnými, Any,
     literály, prvky kolekcí a atributy, složená přiřazení, porovnání
     včetně Int/Float, String (index, výřez, metody, UTF-8), List,
     Dictionary, Tuple, comprehension, cykly, `and`/`or`;
   - `float_divmod_local_conformance` (0.10.13) a `float_unboxed_conformance`
     (0.10.11).

## Co se ověřilo

- Chyba reprodukována na 0.10.13. `float_numeric_leaf_conformance` se
  na 0.10.13 liší na 41 řádcích, všechny u `^` s Floatem. S opravou je
  shodný s 0.10.10.
- `differential_check.py`: všechny čtyři testy shodné s 0.10.10; jediná
  povolená odchylka je `(1, 2) in [..., (1, 2)]` (záměrná oprava 0.10.12).
- Ostatní ověření v `tests/release/0.10.14/README.md`.

## Známá omezení

Beze změny proti 0.10.13: mazání ze slovníku od začátku je O(n) na položku,
hluboká rekurze skončí SIGSEGV, index registru a manifest `lsl update` nejsou
podepsané s platností.
