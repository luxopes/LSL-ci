# LSL 0.10.9 — release evidence

- `build.json`: `build_release.py`; změna generování `//` a `%` chtěla
  dvoufázový bootstrap: přechodový překladač `lslc` 0.10.8 přeložený
  ze zdrojů 0.10.9 (`--seed`), pak frontend i backend fixed point
  bajtově shodné. Přestavba runtime všech 12 cílů novým překladačem dala
  bajtově shodné objekty (společný pevný bod). LuxIR 0.4.4 beze změny.
- Plný runner `LUXIR_SOURCE=… tests/lsl-test qbe`: `pure LSL tests passed`.
- Bundly: `wasm32-wasi` 91 z 91; `linux-x86_64-gnu` 123 ze 124 (nový
  `gtk_window_conformance` prošel; jediné selhání `gio_conformance`
  „Features is a list“ je prostředí stroje, stejně jako u 0.10.6–0.10.8).
- `gtk_window_conformance.lsl` (Xvfb bez správce oken): souřadnice
  `gdk_event_get_root_coords` z ručně sestavené `GdkEventButton`, nuly pro
  událost bez souřadnic, `event_window_state` z `GdkEventWindowState`,
  třídy CSS, `window_set_rgba`, `widget_shape_rounded`,
  `widget_input_rect`, rozmazání a sytost obrázku cairo i pixbufu (RGBA),
  `surface_to_intarray` / `intarray_to_surface` tam a zpět.
- Se správcem oken (Xvfb + xfwm4 bez kompozitoru, xdotool, wmctrl):
  okno bez dekorací 200×150 na 100,100; tažení myší o (300, 250) přes
  `window_drag_from_event` → okno na 400,350; tažení v pravém dolním rohu
  přes `window_resize_from_event(…, EDGE_SOUTH_EAST, …)` o (120, 120) →
  320×270; `wmctrl -b add,maximized_*` (maximalizace správcem, ne
  aplikací) → `window-state-event` se změnou MAXIMIZED = True,
  `window_is_maximized` True, 0,0 1280×800; odebrání → False a původní
  geometrie.
- Dělení: `work(50 000 000, 7)` (`i // b + i % b`, b proměnná): 0.10.8
  3,64 s, 0.10.9 2,46 s (medián 3 běhů), výsledky shodné včetně
  záporného dělitele a dělitele 1. CPU čas překladu
  `tests/abs_conformance.lsl` i `stdlib/gtk.lsl` beze změny
  (0,262 s a 0,385 s, medián 7).
- Rozmazání: `cairo.image_surface_blur` 1920×1080 r=30 0,15 s,
  `image_surface_saturate` 17 ms; `gfx.raster_blur` 120×80 r=8 1,2 ms,
  1920×1080 r=30 0,30 s. Paměť navíc jeden řádek (malloc/free, resp.
  jedno `IntArray` délky max(šířka, výška)).
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS (bez qemu
  a wine), `verify_release.py`, podpis kanálu `lsl update`.
