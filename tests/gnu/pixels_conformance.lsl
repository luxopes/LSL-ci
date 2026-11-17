# Hromadná práce s pixely (cairo, GdkPixbuf) – okrajové případy nalezené
# po 0.10.9: Float poloměr, obří poloměr, formáty mimo 32 bitů, obří faktor
# sytosti, okraje průhledného pixbufu RGBA. Nepotřebuje displej.
load glib
load gtk
load cairo

function solid(format, width, height, red, green, blue, alpha):
    image = cairo.image_surface_create(format, width, height)
    context = cairo.create(image)
    call cairo.set_source_rgba(context, red, green, blue, alpha)
    call cairo.set_operator(context, cairo.OPERATOR_SOURCE)
    call cairo.paint(context)
    call cairo.destroy(context)
    return image
end

# Float poloměr = stejný výsledek jako Int (dřív zamrzlo).
a = solid(cairo.FORMAT_ARGB32, 16, 16, 1, 0, 0, 1)
b = solid(cairo.FORMAT_ARGB32, 16, 16, 1, 0, 0, 1)
cr = cairo.create(a)
call cairo.set_source_rgb(cr, 0, 0, 1)
call cairo.rectangle(cr, 8, 0, 8, 16)
call cairo.fill(cr)
call cairo.destroy(cr)
cr = cairo.create(b)
call cairo.set_source_rgb(cr, 0, 0, 1)
call cairo.rectangle(cr, 8, 0, 8, 16)
call cairo.fill(cr)
call cairo.destroy(cr)
call cairo.image_surface_blur(a, 3)
call cairo.image_surface_blur(b, 3.7)
print "float radius", cairo.image_surface_pixel(a, 7, 5) == cairo.image_surface_pixel(b, 7, 5), cairo.image_surface_pixel(a, 7, 5)

# Obří poloměr: rychle, výsledek je průměr řádku/sloupce (ne černá).
start = monotonic()
call cairo.image_surface_blur(a, 2000000000)
print "huge radius", monotonic() - start < 5.0, cairo.image_surface_pixel(a, 0, 0) == cairo.image_surface_pixel(a, 15, 15), (cairo.image_surface_pixel(a, 0, 0) & 255) > 64

# Formáty mimo ARGB32/RGB24 odmítne (dřív zápis mimo obrázek).
for format in [2, 3, 4]:
    surface = cairo.image_surface_create(format, 64, 64)
    try:
        call cairo.image_surface_blur(surface, 3)
        print "blur", format, "accepted"
    else:
        print "blur", format, last_error()
    end
    try:
        call cairo.image_surface_saturate(surface, 0.0)
        print "saturate", format, "accepted"
    else:
        print "saturate", format, last_error()
    end
    try:
        call cairo.surface_to_intarray(surface)
        print "to_intarray", format, "accepted"
    else:
        print "to_intarray", format, last_error()
    end
end
rgb = solid(cairo.FORMAT_RGB24, 4, 4, 0, 1, 0, 1)
call cairo.image_surface_blur(rgb, 2)
print "rgb24", cairo.image_surface_pixel(rgb, 1, 1) % 16777216

# Obří faktor sytosti: červená zůstane červená (dřív přetečení).
red = solid(cairo.FORMAT_ARGB32, 2, 2, 1, 0, 0, 1)
call cairo.image_surface_saturate(red, 1e300)
half = solid(cairo.FORMAT_ARGB32, 2, 2, 1, 0.5, 0, 0.5)
call cairo.image_surface_saturate(half, 4)
print "saturate", cairo.image_surface_pixel(red, 0, 0), cairo.image_surface_pixel(half, 0, 0)
call cairo.image_surface_saturate(red, -5)
print "negative", cairo.image_surface_pixel(red, 0, 0)

# intarray_to_surface se špatnou délkou: chyba, ne prázdný obrázek.
try:
    call cairo.intarray_to_surface([1, 2, 3], 2, 2)
    print "short pixels accepted"
else:
    print "short pixels", last_error()
end

# Pixbuf RGBA: bílé neprůhledné vedle průhledné černé; rozmazaný okraj je
# bílý s menší alfou, ne šedý (dřív 94,94,94 při alfě 94).
pixbuf = __lsl_qbe_call5(__lsl_symbol("gdk_pixbuf_new"), 0, 1, 8, 8, 1)
pixels = __lsl_qbe_call1(__lsl_symbol("gdk_pixbuf_get_pixels"), pixbuf)
column = 0
while column < 8:
    value = 0
    if column < 4:
        value = 4294967295
    end
    call __lsl_qbe_store32(pixels + column * 4, value)
    column += 1
end
call gtk.pixbuf_blur(pixbuf, 2.0)
edge = []
column = 3
while column < 6:
    edge.append([__lsl_qbe_load8(pixels + column * 4), __lsl_qbe_load8(pixels + column * 4 + 1), __lsl_qbe_load8(pixels + column * 4 + 2), __lsl_qbe_load8(pixels + column * 4 + 3)])
    column += 1
end
print "pixbuf edge", edge
call glib.object_unref(pixbuf)
print "done"
