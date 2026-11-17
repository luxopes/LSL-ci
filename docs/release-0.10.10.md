# Release LSL 0.10.10

Vydáno 17. 11. 2026. Backend LuxIR 0.4.4 (beze změny).

Opravné vydání z cíleného hledání chyb: nezávislá kontrola kódu 0.10.9,
ověření manuálu (344 ukázek kódu přeložených proti dokumentaci) a porovnání
vestavěných funkcí s referencí.

## Opravy v jazyce

- **`print(a, b)`** (závorka hned za `print`, přes celý řádek) vypíše
  argumenty oddělené mezerou, jak říká reference (a jako v Pythonu). Dosud
  vypsal n-tici `('a', 1)`. S mezerou `print (a, b)` dál vypíše n-tici,
  stejně jako `print((a, b))`; `print (a), b` a `print(x) * 2` se nemění.
- **`call print(...)`** (a `printl`, `printr`) funguje tak, jak ho učí
  kapitoly 2 a 3 manuálu; dosud chyba „unknown native function: print“.
- **`input_eof()`**: nová vestavěná funkce. `input()` na konci vstupu vrací
  `""` a program dosud nemohl poznat konec od prázdného řádku, takže
  interaktivní smyčka se po Ctrl+D nebo na konci roury zacyklila.
- **`from modul load a, b as c`** importuje víc jmen (manuál to ukazoval,
  parser to odmítal). Neexistující jméno hlásí hned u importu chyba E3003;
  dosud prošlo a při použití chyba ukazovala vnitřní jméno
  `@lsl_module_0@…`.
- **`lux.version`** vracel „0.7.8“; nyní odpovídá `lsl version`.

## Opravy v knihovnách (z 0.10.9)

- `cairo.image_surface_blur` a `gtk.pixbuf_blur` s Float poloměrem
  (`2.0`) zamrzly; poloměr se teď převádí na Int.
- Rozmazání a sytost na obrázcích jiných formátů než ARGB32/RGB24 (A8, A1,
  RGB16_565) zapisovaly mimo obrázek a program spadl; nyní `ValueError`.
  Totéž `surface_to_intarray`.
- Obří poloměr (miliardy) zamrzl a velké okno dávalo černou; počáteční
  okno se počítá v O(min(r, délka řádku)) a okno je omezené. Cena
  rozmazání teď opravdu nezávisí na poloměru.
- `gtk.pixbuf_blur` na RGBA tmavil okraje u průhledných pixelů (bílá vedle
  průhledné černé dávala šedou); rozmazává se předem vynásobené alfou.
- `image_surface_saturate` s obřím faktorem přetekl (červená → tyrkysová);
  faktor se omezí na 0–256.
- `intarray_to_surface` se špatnou délkou pole vracel prázdný obrázek;
  nyní `ValueError`.
- Balíček **gfx 0.10.10**: `raster_blur` a `raster_saturate` zachovají
  alfa bajt (pixely `0xAARRGGBB` z `cairo.surface_to_intarray`), obří
  poloměr je rychlý, faktor sytosti omezený.

## Ostatní

- `examples/system_setup.lsl` měnil hostname, časové pásmo, locale,
  balíčky a uživatele hned po spuštění (varoval jen komentář). Bez
  argumentu `--apply` teď jen vypíše plán.
- Manuál: reference uváděla vestavěné `round(x)` (je jen `math.round`)
  a verzi 0.8.9; ukázka v kapitole 4 používala identifikátor s diakritikou
  (`vnořeny`), který lexer nepřijme.

## Ověření

Podrobnosti v `tests/release/0.10.10/README.md`.

## Známá omezení

- `x = print(...)` (print jako hodnota) dál není podporované; manuál ho
  neuvádí.
- Podepsaný kanál `lsl update` zůstává na 0.10.6.
