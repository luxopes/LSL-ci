# Release LSL 0.10.9

Vydáno 17. 11. 2026. Backend LuxIR 0.4.4 (beze změny).

Doplňky pro GTK aplikace LuxOS se skleněným vzhledem (požadavky
z prototypu aplikace): okno bez dekorací táhne a zvětšuje správce oken,
stav okna jde číst, obrázky se rozmazávají a mění sytost hromadně místo
pixel po pixelu. Celočíselné `//` a `%` s proměnným dělitelem jsou
rychlejší.

## Novinky

- **`gtk`: přesun a změna velikosti správcem oken.**
  `window_begin_move_drag(okno, tlačítko, x_root, y_root, čas)`,
  `window_begin_resize_drag(okno, hrana, …)` s konstantami
  `gtk.EDGE_NORTH_WEST` … `EDGE_SOUTH_EAST` a zkratky
  `window_drag_from_event(okno, event)`,
  `window_resize_from_event(okno, hrana, event)`. Okno se přichytává
  k okrajům a jde přetáhnout na jinou plochu nebo monitor.
- **`gtk`: souřadnice vůči obrazovce** `event_root_coords(event)`,
  `event_x_root`, `event_y_root` přes `gdk_event_get_root_coords` (ne
  pevné offsety struktury).
- **`gtk`: stav okna.** `event_window_state(event)` → `[změněné bity,
  nový stav]` pro `window-state-event`, konstanty `gtk.WINDOW_STATE_*`
  (`MAXIMIZED`, `FULLSCREEN`, `ICONIFIED`, `FOCUSED`, `TILED`, …),
  `window_is_maximized`, `window_is_fullscreen`, `window_state`,
  `window_unmaximize`, `window_deiconify`.
- **`gtk`: pomůcky z LuxOS** `widget_set_class(widget, třída, zapnuto)`,
  `widget_has_class`, `window_set_rgba(okno)`, `widget_shape_rounded(widget,
  šířka, výška, poloměr)`, `widget_input_rect`.
- **Rozmazání a sytost bez smyček LSL.** `cairo.image_surface_blur(surface,
  poloměr)` a `cairo.image_surface_saturate(surface, faktor)` upravují
  obrázek na místě (tři krabicové průchody ≈ Gauss, cena nezávisí na
  poloměru, paměť navíc jeden řádek pixelů). Totéž pro GdkPixbuf
  `gtk.pixbuf_blur`, `gtk.pixbuf_saturate`, k tomu `pixbuf_scale_simple`,
  `pixbuf_copy`, `pixbuf_to_surface`. Balíček `gfx` 0.10.9 přidává
  `raster_blur` a `raster_saturate` nad `IntArray`.
- **Pixely obrázku cairo hromadně:** `cairo.surface_to_intarray`,
  `intarray_to_surface`, `intarray_to_rgb_surface` (pixely gfx bez alfy),
  `surface_data`, `surface_stride`, `surface_format`, `surface_flush`,
  `surface_mark_dirty`.
- **Dokumentace:** kapitola GTK upozorňuje, že systémové téma stylizuje
  běžné třídy (`.sidebar`, `.title`, `.card`, …), a radí vlastní třídy
  s předponou aplikace.

## Rychlejší celočíselné dělení

`a // b` a `a % b` se statickým typem `Int` a proměnným dělitelem počítaly
dvě strojová dělení (`div` a `rem`); zbytek se teď dopočítá násobením
z podílu. Smyčka se 100 milióny `i // b + i % b` běží 2,46 s místo
3,64 s (−33 %); výsledky jsou shodné i pro záporné dělitele. Rychlost
překladu se nemění (CPU čas překladu shodný s 0.10.8).

## Výkon nových funkcí

- `cairo.image_surface_blur` 1920×1080, poloměr 30: 0,15 s;
  `image_surface_saturate` 1920×1080: 17 ms. Bez kopie obrázku.
- `gfx.raster_blur` 120×80, poloměr 8: 1,2 ms; 1920×1080, poloměr 30:
  0,30 s; `raster_saturate` 1920×1080: 40 ms.
- Dosud se v LSL rozmazávalo pixel po pixelu přes `image_surface_pixel`
  a `rectangle` + `fill` pro každý pixel (tisíce volání C na řádek).

## Ověření

Podrobnosti v `tests/release/0.10.9/README.md`.

## Známá omezení

- Okno prosvítá jen na tapetu, ne na okna pod sebou: xfwm4 na X11 neumí
  rozmazání pozadí oken; opravdové prosvítání chce kompozitor s rozmazáním
  (např. picom). Mimo LSL.
- Podepsaný kanál `lsl update` zůstává na 0.10.6.
