# Modul gtk, doplňky 0.10.9: souřadnice událostí vůči obrazovce, stav okna
# (window-state-event), přesun/změna velikosti správcem oken, třídy CSS,
# průhledné okno, tvar se zaoblenými rohy, rozmazání a sytost pixbufu
# a obrázku cairo, pixely obrázku do IntArray a zpět. Bez DISPLAY se test
# spustí znovu pod xvfb-run; bez něj vypíše SKIP.
load env
load glib
load gtk
load cairo

if env.get("DISPLAY") == None and env.get("WAYLAND_DISPLAY") == None:
    launcher = glib.find_program_in_path("xvfb-run")
    if launcher == "":
        print("SKIP: no xvfb-run")
    else:
        exit(run(glib.find_program_in_path("env"), ["NO_AT_BRIDGE=1", launcher, "-a", executable_path()]))
    end
    exit(0)
end

call gtk.init()
window = gtk.window_new("Okno")
call gtk.window_set_decorated(window, False)
call gtk.window_set_default_size(window, 120, 80)

# Událost button-press sestavená ručně (GdkEventButton): x_root, y_root.
press = __lsl_qbe_call1(__lsl_symbol("gdk_event_new"), 4)
call __lsl_qbe_store64(press + 64, __lsl_float_bits(310.5))
call __lsl_qbe_store64(press + 72, __lsl_float_bits(42.25))
call __lsl_qbe_store32(press + 52, 1)
call __lsl_qbe_store32(press + 20, 1234)
print gtk.event_root_coords(press), gtk.event_x_root(press), gtk.event_y_root(press), gtk.event_button(press), gtk.event_time(press)
# Událost bez souřadnic (GDK_DELETE) dá nuly.
other = __lsl_qbe_call1(__lsl_symbol("gdk_event_new"), 1)
print gtk.event_root_coords(other)

# window-state-event: změněno MAXIMIZED, nový stav MAXIMIZED | FOCUSED.
state = __lsl_qbe_call1(__lsl_symbol("gdk_event_new"), 32)
call __lsl_qbe_store32(state + 20, gtk.WINDOW_STATE_MAXIMIZED)
call __lsl_qbe_store32(state + 24, gtk.WINDOW_STATE_MAXIMIZED + gtk.WINDOW_STATE_FOCUSED)
print gtk.event_window_state(state)
changes = gtk.event_window_state(state)
print (changes[1] & gtk.WINDOW_STATE_MAXIMIZED) != 0, (changes[1] & gtk.WINDOW_STATE_FULLSCREEN) != 0
print gtk.EDGE_NORTH_WEST, gtk.EDGE_SOUTH_EAST, gtk.WINDOW_STATE_ICONIFIED, gtk.WINDOW_STATE_FULLSCREEN

# Třídy CSS.
box = gtk.box_new(gtk.VERTICAL, 0)
call gtk.widget_set_class(box, "app-side", True)
print gtk.widget_has_class(box, "app-side")
call gtk.widget_set_class(box, "app-side", False)
print gtk.widget_has_class(box, "app-side")
call gtk.container_add(window, box)

# Průhlednost bez kompozitoru nejde (Xvfb), okno se ale vykreslí.
print gtk.window_set_rgba(window) == gtk.screen_is_composited()
call gtk.widget_show_all(window)
call gtk.pump()
call gtk.widget_shape_rounded(window, 120, 80, 12)
call gtk.widget_input_rect(window, 0, 0, 60, 80)
call gtk.widget_input_rect(window, 0, 0, -1, -1)
print gtk.window_is_maximized(window), gtk.window_is_fullscreen(window), (gtk.window_state(window) & gtk.WINDOW_STATE_WITHDRAWN) == 0
# Bez správce oken je tažení no-op; nesmí spadnout.
call gtk.window_drag_from_event(window, press)
call gtk.window_resize_from_event(window, gtk.EDGE_SOUTH_EAST, press)
call gtk.pump()

# Obrázek: levá půlka červená, pravá modrá; rozmazání smíchá hranu.
surface = cairo.image_surface_create(cairo.FORMAT_ARGB32, 64, 16)
cr = cairo.create(surface)
call cairo.set_source_rgb(cr, 1, 0, 0)
call cairo.rectangle(cr, 0, 0, 32, 16)
call cairo.fill(cr)
call cairo.set_source_rgb(cr, 0, 0, 1)
call cairo.rectangle(cr, 32, 0, 32, 16)
call cairo.fill(cr)
call cairo.destroy(cr)
print cairo.image_surface_pixel(surface, 31, 8), cairo.image_surface_pixel(surface, 32, 8)
pixels = cairo.surface_to_intarray(surface)
print len(pixels), pixels[0], pixels[63]
call cairo.image_surface_blur(surface, 6)
print cairo.image_surface_pixel(surface, 0, 8), cairo.image_surface_pixel(surface, 31, 8), cairo.image_surface_pixel(surface, 32, 8), cairo.image_surface_pixel(surface, 63, 8)
call cairo.image_surface_blur(surface, 0)
call cairo.image_surface_saturate(surface, 0)
print cairo.image_surface_pixel(surface, 0, 8), cairo.image_surface_pixel(surface, 63, 8)
back = cairo.intarray_to_surface(pixels, 64, 16)
print cairo.image_surface_pixel(back, 0, 0), cairo.image_surface_pixel(back, 63, 15)
rgb = cairo.intarray_to_rgb_surface([16711680, 255], 2, 1)
print cairo.surface_format(rgb), cairo.image_surface_pixel(rgb, 0, 0) % 16777216, cairo.image_surface_pixel(rgb, 1, 0) % 16777216

# Pixbuf (RGBA i RGB): rozmazání a sytost na místě.
png = "lsl-gtk-window-" + String(Int(monotonic() * 1000000.0)) + ".png"
call cairo.surface_write_to_png(back, png)
pixbuf = gtk.pixbuf_new_from_file(png)
call unlink(png)
small = gtk.pixbuf_scale_simple(pixbuf, 32, 8, gtk.INTERP_BILINEAR)
print gtk.pixbuf_get_width(small), gtk.pixbuf_get_height(small)
call gtk.pixbuf_blur(pixbuf, 6)
call gtk.pixbuf_saturate(pixbuf, 0.0)
blurred = gtk.pixbuf_to_surface(pixbuf)
print cairo.image_surface_pixel(blurred, 0, 8), cairo.image_surface_pixel(blurred, 31, 8)
copy = gtk.pixbuf_copy(small)
call gtk.pixbuf_saturate(copy, 2.0)
print cairo.image_surface_pixel(gtk.pixbuf_to_surface(copy), 0, 0)
call glib.object_unref(copy)
call glib.object_unref(small)
call glib.object_unref(pixbuf)
print "done"
