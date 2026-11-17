# lsl: internal-abi
# lsl: link libcairo.so.2
# Cairo přímo z LSL (cíl linux-x86_64-gnu): kreslení v obsluze signálu
# draw (cr je cairo_t z GTK) nebo do obrázku (image_surface_create +
# create). Souřadnice a barvy jsou Float (Int se převede); pravidla psaní
# modulu viz glib.lsl.

# cairo_line_cap_t, cairo_line_join_t, cairo_operator_t, cairo_format_t
LINE_CAP_BUTT = 0
LINE_CAP_ROUND = 1
LINE_CAP_SQUARE = 2
LINE_JOIN_MITER = 0
LINE_JOIN_ROUND = 1
LINE_JOIN_BEVEL = 2
OPERATOR_CLEAR = 0
OPERATOR_SOURCE = 1
OPERATOR_OVER = 2
FORMAT_ARGB32 = 0
FORMAT_RGB24 = 1
ANTIALIAS_DEFAULT = 0
ANTIALIAS_NONE = 1
FONT_SLANT_NORMAL = 0
FONT_SLANT_ITALIC = 1
FONT_WEIGHT_NORMAL = 0
FONT_WEIGHT_BOLD = 1
PI = 3.141592653589793

function cstr(text):
    return __lsl_address(text) + 16
end

function ptr(value):
    return __lsl_unbox_int(value)
end

# --- zdroj barvy, čáry ---

function set_source_rgb(cr, red, green, blue):
    return __lsl_qbe_call4(__lsl_symbol("cairo_set_source_rgb"), ptr(cr), Float(red), Float(green), Float(blue))
end

function set_source_rgba(cr, red, green, blue, alpha):
    return __lsl_qbe_call5(__lsl_symbol("cairo_set_source_rgba"), ptr(cr), Float(red), Float(green), Float(blue), Float(alpha))
end

# Barva ze seznamu [r, g, b, a] (gtk.widget_get_color).
function set_source_color(cr, color):
    return set_source_rgba(cr, color[0], color[1], color[2], color[3])
end

function set_line_width(cr, width):
    return __lsl_qbe_call2(__lsl_symbol("cairo_set_line_width"), ptr(cr), Float(width))
end

function get_line_width(cr):
    return __lsl_qbe_fcall1(__lsl_symbol("cairo_get_line_width"), ptr(cr))
end

function set_line_cap(cr, cap):
    return __lsl_qbe_call2(__lsl_symbol("cairo_set_line_cap"), ptr(cr), ptr(cap))
end

function set_line_join(cr, join):
    return __lsl_qbe_call2(__lsl_symbol("cairo_set_line_join"), ptr(cr), ptr(join))
end

function set_operator(cr, operator):
    return __lsl_qbe_call2(__lsl_symbol("cairo_set_operator"), ptr(cr), ptr(operator))
end

function set_antialias(cr, antialias):
    return __lsl_qbe_call2(__lsl_symbol("cairo_set_antialias"), ptr(cr), ptr(antialias))
end

# Čárkování: délky úseků [kresli, mezera, …] a posun; prázdný seznam ruší.
function set_dash(cr, lengths, offset):
    count = len(lengths)
    bytes = __lsl_byte_zeros(8 * count + 8)
    data = __lsl_qbe_load64(__lsl_address(bytes) + 24)
    index = 0
    while index < count:
        __lsl_qbe_store64(data + 8 * index, __lsl_float_bits(Float(lengths[index])))
        index += 1
    end
    return __lsl_qbe_call4(__lsl_symbol("cairo_set_dash"), ptr(cr), data, count, Float(offset))
end

# --- cesty ---

function new_path(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_new_path"), ptr(cr))
end

function close_path(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_close_path"), ptr(cr))
end

function move_to(cr, x, y):
    return __lsl_qbe_call3(__lsl_symbol("cairo_move_to"), ptr(cr), Float(x), Float(y))
end

function line_to(cr, x, y):
    return __lsl_qbe_call3(__lsl_symbol("cairo_line_to"), ptr(cr), Float(x), Float(y))
end

function rel_move_to(cr, dx, dy):
    return __lsl_qbe_call3(__lsl_symbol("cairo_rel_move_to"), ptr(cr), Float(dx), Float(dy))
end

function rel_line_to(cr, dx, dy):
    return __lsl_qbe_call3(__lsl_symbol("cairo_rel_line_to"), ptr(cr), Float(dx), Float(dy))
end

function curve_to(cr, x1, y1, x2, y2, x3, y3):
    return __lsl_qbe_call7(__lsl_symbol("cairo_curve_to"), ptr(cr), Float(x1), Float(y1), Float(x2), Float(y2), Float(x3), Float(y3))
end

function rectangle(cr, x, y, width, height):
    return __lsl_qbe_call5(__lsl_symbol("cairo_rectangle"), ptr(cr), Float(x), Float(y), Float(width), Float(height))
end

# Oblouk se středem [xc, yc] a poloměrem od úhlu angle1 do angle2 (radiány).
function arc(cr, xc, yc, radius, angle1, angle2):
    return __lsl_qbe_call6(__lsl_symbol("cairo_arc"), ptr(cr), Float(xc), Float(yc), Float(radius), Float(angle1), Float(angle2))
end

function arc_negative(cr, xc, yc, radius, angle1, angle2):
    return __lsl_qbe_call6(__lsl_symbol("cairo_arc_negative"), ptr(cr), Float(xc), Float(yc), Float(radius), Float(angle1), Float(angle2))
end

# Obdélník se zaoblenými rohy (dlaždice, zvýraznění dne).
function rounded_rectangle(cr, x, y, width, height, radius):
    r = Float(radius)
    call new_path(cr)
    call arc(cr, Float(x) + Float(width) - r, Float(y) + r, r, -PI / 2.0, 0.0)
    call arc(cr, Float(x) + Float(width) - r, Float(y) + Float(height) - r, r, 0.0, PI / 2.0)
    call arc(cr, Float(x) + r, Float(y) + Float(height) - r, r, PI / 2.0, PI)
    call arc(cr, Float(x) + r, Float(y) + r, r, PI, 3.0 * PI / 2.0)
    return close_path(cr)
end

function fill(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_fill"), ptr(cr))
end

function fill_preserve(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_fill_preserve"), ptr(cr))
end

function stroke(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_stroke"), ptr(cr))
end

function stroke_preserve(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_stroke_preserve"), ptr(cr))
end

function paint(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_paint"), ptr(cr))
end

function paint_with_alpha(cr, alpha):
    return __lsl_qbe_call2(__lsl_symbol("cairo_paint_with_alpha"), ptr(cr), Float(alpha))
end

function clip(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_clip"), ptr(cr))
end

function reset_clip(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_reset_clip"), ptr(cr))
end

function save(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_save"), ptr(cr))
end

function restore(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_restore"), ptr(cr))
end

# --- transformace ---

function translate(cr, tx, ty):
    return __lsl_qbe_call3(__lsl_symbol("cairo_translate"), ptr(cr), Float(tx), Float(ty))
end

function scale(cr, sx, sy):
    return __lsl_qbe_call3(__lsl_symbol("cairo_scale"), ptr(cr), Float(sx), Float(sy))
end

function rotate(cr, angle):
    return __lsl_qbe_call2(__lsl_symbol("cairo_rotate"), ptr(cr), Float(angle))
end

# --- jednoduchý text (bez Pango: ASCII, bez zalamování) ---

function select_font_face(cr, family, slant, weight):
    return __lsl_qbe_call4(__lsl_symbol("cairo_select_font_face"), ptr(cr), cstr(family), ptr(slant), ptr(weight))
end

function set_font_size(cr, size):
    return __lsl_qbe_call2(__lsl_symbol("cairo_set_font_size"), ptr(cr), Float(size))
end

function show_text(cr, text):
    return __lsl_qbe_call2(__lsl_symbol("cairo_show_text"), ptr(cr), cstr(text))
end

# Rozměry textu [x_bearing, y_bearing, width, height, x_advance, y_advance].
function text_extents(cr, text):
    bytes = __lsl_byte_zeros(48)
    data = __lsl_qbe_load64(__lsl_address(bytes) + 24)
    call __lsl_qbe_call3(__lsl_symbol("cairo_text_extents"), ptr(cr), cstr(text), data)
    result = []
    index = 0
    while index < 6:
        result.append(__lsl_float_from_bits(__lsl_qbe_load64(data + 8 * index)))
        index += 1
    end
    return result
end

# --- přechody ---

function pattern_create_linear(x0, y0, x1, y1):
    return __lsl_qbe_call4(__lsl_symbol("cairo_pattern_create_linear"), Float(x0), Float(y0), Float(x1), Float(y1))
end

function pattern_create_radial(cx0, cy0, radius0, cx1, cy1, radius1):
    return __lsl_qbe_call6(__lsl_symbol("cairo_pattern_create_radial"), Float(cx0), Float(cy0), Float(radius0), Float(cx1), Float(cy1), Float(radius1))
end

function pattern_add_color_stop_rgba(pattern, offset, red, green, blue, alpha):
    return __lsl_qbe_call6(__lsl_symbol("cairo_pattern_add_color_stop_rgba"), ptr(pattern), Float(offset), Float(red), Float(green), Float(blue), Float(alpha))
end

function set_source(cr, pattern):
    return __lsl_qbe_call2(__lsl_symbol("cairo_set_source"), ptr(cr), ptr(pattern))
end

function pattern_destroy(pattern):
    return __lsl_qbe_call1(__lsl_symbol("cairo_pattern_destroy"), ptr(pattern))
end

# --- obrázky mimo okno ---

function image_surface_create(format, width, height):
    return __lsl_qbe_call3(__lsl_symbol("cairo_image_surface_create"), ptr(format), ptr(width), ptr(height))
end

function image_surface_create_from_png(path):
    return __lsl_qbe_call1(__lsl_symbol("cairo_image_surface_create_from_png"), cstr(path))
end

function image_surface_get_width(surface):
    return __lsl_qbe_call1(__lsl_symbol("cairo_image_surface_get_width"), ptr(surface))
end

function image_surface_get_height(surface):
    return __lsl_qbe_call1(__lsl_symbol("cairo_image_surface_get_height"), ptr(surface))
end

# cairo_status_t: 0 = CAIRO_STATUS_SUCCESS.
function surface_status(surface):
    return __lsl_qbe_call1(__lsl_symbol("cairo_surface_status"), ptr(surface))
end

function surface_write_to_png(surface, path):
    return __lsl_qbe_call2(__lsl_symbol("cairo_surface_write_to_png"), ptr(surface), cstr(path))
end

function surface_destroy(surface):
    return __lsl_qbe_call1(__lsl_symbol("cairo_surface_destroy"), ptr(surface))
end

function set_source_surface(cr, surface, x, y):
    return __lsl_qbe_call4(__lsl_symbol("cairo_set_source_surface"), ptr(cr), ptr(surface), Float(x), Float(y))
end

function create(surface):
    return __lsl_qbe_call1(__lsl_symbol("cairo_create"), ptr(surface))
end

function destroy(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_destroy"), ptr(cr))
end

function status(cr):
    return __lsl_qbe_call1(__lsl_symbol("cairo_status"), ptr(cr))
end

# Pixel obrázku ARGB32 jako číslo 0xAARRGGBB (testy, odečet barvy).
function image_surface_pixel(surface, x, y):
    call __lsl_qbe_call1(__lsl_symbol("cairo_surface_flush"), ptr(surface))
    data = __lsl_qbe_call1(__lsl_symbol("cairo_image_surface_get_data"), ptr(surface))
    stride = __lsl_qbe_call1(__lsl_symbol("cairo_image_surface_get_stride"), ptr(surface))
    return __lsl_qbe_u32(__lsl_qbe_load32(data + ptr(y) * stride + ptr(x) * 4))
end

# --- hromadná práce s pixely ---
# Obrázek ARGB32 (FORMAT_ARGB32) má v paměti řádky po stride bajtech, pixel
# jako 32bitové slovo 0xAARRGGBB s barvou předem vynásobenou alfou. Po
# zápisu do dat vlastním kódem zavolej surface_mark_dirty.

function surface_flush(surface):
    return __lsl_qbe_call1(__lsl_symbol("cairo_surface_flush"), ptr(surface))
end

function surface_mark_dirty(surface):
    return __lsl_qbe_call1(__lsl_symbol("cairo_surface_mark_dirty"), ptr(surface))
end

# Adresa pixelů obrázku (po flush), 0 u jiného než obrázkového povrchu.
function surface_data(surface):
    call surface_flush(surface)
    return __lsl_qbe_call1(__lsl_symbol("cairo_image_surface_get_data"), ptr(surface))
end

function surface_stride(surface):
    return __lsl_qbe_call1(__lsl_symbol("cairo_image_surface_get_stride"), ptr(surface))
end

function surface_format(surface):
    return __lsl_qbe_call1(__lsl_symbol("cairo_image_surface_get_format"), ptr(surface))
end

# Pixely obrázku do IntArray (řádek za řádkem, šířka × výška prvků
# 0xAARRGGBB) pro gfx.raster_*. Pozor na paměť: prvek má 8 bajtů, tedy
# dvojnásobek obrázku; úpravy přímo v obrázku (image_surface_blur,
# image_surface_saturate) žádnou kopii nedělají.
function surface_to_intarray(surface):
    width = Int(image_surface_get_width(surface))
    height = Int(image_surface_get_height(surface))
    data = Int(surface_data(surface))
    if data == 0:
        return __lsl_int_zeros(0)
    end
    call require_32bit(surface, "surface_to_intarray")
    pixels = __lsl_int_zeros(width * height)
    stride = Int(surface_stride(surface))
    row = 0
    while row < height:
        call __lsl_mem_unpack(pixels, row * width, data + row * stride, width)
        row = row + 1
    end
    return pixels
end

# IntArray (nebo seznam) šířka × výška (0xAARRGGBB, předem vynásobené alfou) do nového
# obrázku ARGB32. Pixely gfx bez alfy (0xRRGGBB) dej do intarray_to_rgb_surface.
function intarray_to_surface(pixels, width, height):
    return pixels_to_surface(pixels, width, height, FORMAT_ARGB32)
end

# Totéž do obrázku RGB24 (horní bajt se nečte), pro plochy gfx.
function intarray_to_rgb_surface(pixels, width, height):
    return pixels_to_surface(pixels, width, height, FORMAT_RGB24)
end

function pixels_to_surface(pixels, width, height, format):
    if type(pixels) == "List":
        values = __lsl_int_zeros(len(pixels))
        index = 0
        for value in pixels:
            values[index] = Int(value)
            index = index + 1
        end
        pixels = values
    end
    source = IntArray(pixels)
    w = Int(width)
    h = Int(height)
    if w <= 0 or h <= 0 or w > len(source) or h > len(source) or len(source) < w * h:
        Error(ValueError: "pixels must hold width * height values")
    end
    surface = image_surface_create(format, w, h)
    data = Int(surface_data(surface))
    if data == 0:
        return surface
    end
    stride = Int(surface_stride(surface))
    row = 0
    while row < h:
        call __lsl_mem_pack(data + row * stride, source, row * w, 0, w)
        row = row + 1
    end
    call surface_mark_dirty(surface)
    return surface
end

# Jen 32bitové pixely (ARGB32, RGB24); A8, A1 a RGB16_565 mají jiný počet
# bajtů na pixel a jádra by četla a psala mimo obrázek.
function require_32bit(surface, action):
    format = Int(surface_format(surface))
    if format != FORMAT_ARGB32 and format != FORMAT_RGB24:
        Error(ValueError: action + " supports only FORMAT_ARGB32 and FORMAT_RGB24 surfaces")
    end
    return format
end

# Rozmazání obrázku na místě: tři krabicové průchody ≈ Gauss; dosah je
# radius pixelů (sigma zhruba radius/3). Cena nezávisí na poloměru, paměť
# navíc jen jeden řádek.
function image_surface_blur(surface, radius):
    data = surface_data(surface)
    if data == 0:
        return None
    end
    call require_32bit(surface, "image_surface_blur")
    call blur_pixels(data, image_surface_get_width(surface), image_surface_get_height(surface), surface_stride(surface), 4, radius)
    call surface_mark_dirty(surface)
    return None
end

# Sytost barev na místě: 0 = šedá, 1 = beze změny, 1.5 = sytější.
function image_surface_saturate(surface, factor):
    data = surface_data(surface)
    if data == 0:
        return None
    end
    format = require_32bit(surface, "image_surface_saturate")
    call saturate_pixels(data, image_surface_get_width(surface), image_surface_get_height(surface), surface_stride(surface), 4, 2, format == FORMAT_ARGB32, factor)
    call surface_mark_dirty(surface)
    return None
end

# Jádro rozmazání nad pixely v paměti (cairo i GdkPixbuf): adresa, šířka,
# výška, bajty na řádek, kanály 3 nebo 4 a poloměr v pixelech.
function blur_pixels(data, width, height, stride, channels, radius):
    # Int() převede i Float poloměr; __lsl_unbox_int by z Floatu udělal adresu.
    w = Int(width)
    h = Int(height)
    st = Int(stride)
    ch = Int(channels)
    r = Int(radius)
    if r <= 0 or w <= 0 or h <= 0 or (ch != 3 and ch != 4):
        return 0
    end
    longest = w
    if h > longest:
        longest = h
    end
    scratch = __lsl_qbe_call1(__lsl_symbol("malloc"), longest * 4)
    if scratch == 0:
        return 0
    end
    # Tři průchody s poloměrem r/3 dávají dohromady zhruba stejný dosah.
    # Okno nad 65535 pixelů nemá smysl (víc než obrázek) a rozbilo by
    # převrácenou hodnotu v pevné řádové čárce.
    part = min((r + 2) // 3, 32767)
    round = 0
    while round < 3:
        call box_pass(data, scratch, w, h, ch, st, ch, part)
        call box_pass(data, scratch, h, w, st, ch, ch, part)
        round = round + 1
    end
    call __lsl_qbe_call1(__lsl_symbol("free"), scratch)
    return 0
end

# Jeden krabicový průchod po liniích (řádcích nebo sloupcích): count pixelů
# po step bajtech, lines linií po line_step bajtech. Posuvný součet; dělení
# oknem je násobení převrácenou hodnotou v pevné řádové čárce (2^24).
function box_pass(data, scratch, count, lines, step, line_step, channels, radius):
    base = __lsl_unbox_int(data)
    buffer = __lsl_unbox_int(scratch)
    n = __lsl_unbox_int(count)
    m = __lsl_unbox_int(lines)
    s = __lsl_unbox_int(step)
    ls = __lsl_unbox_int(line_step)
    ch = __lsl_unbox_int(channels)
    r = __lsl_unbox_int(radius)
    window = r + r + 1
    inverse = 16777216 // window
    last = n - 1
    four = ch == 4
    line = 0
    while line < m:
        start = base + line * ls
        s0 = 0
        s1 = 0
        s2 = 0
        s3 = 0
        # Okno kolem pixelu 0 s opakovanými krajními pixely: první pixel
        # (r + 1)×, pixely 1..min(r, last) jednou, poslední pixel za koncem
        # linie tolikrát, kolik okno přesahuje. Cena O(min(r, n)).
        p = start
        lead = r + 1
        s0 = __lsl_qbe_load8(p) * lead
        s1 = __lsl_qbe_load8(p + 1) * lead
        s2 = __lsl_qbe_load8(p + 2) * lead
        if four:
            s3 = __lsl_qbe_load8(p + 3) * lead
        end
        reach = r
        if reach > last:
            reach = last
        end
        k = 1
        while k <= reach:
            p = start + k * s
            s0 = s0 + __lsl_qbe_load8(p)
            s1 = s1 + __lsl_qbe_load8(p + 1)
            s2 = s2 + __lsl_qbe_load8(p + 2)
            if four:
                s3 = s3 + __lsl_qbe_load8(p + 3)
            end
            k = k + 1
        end
        if r > last:
            tail = r - last
            p = start + last * s
            s0 = s0 + __lsl_qbe_load8(p) * tail
            s1 = s1 + __lsl_qbe_load8(p + 1) * tail
            s2 = s2 + __lsl_qbe_load8(p + 2) * tail
            if four:
                s3 = s3 + __lsl_qbe_load8(p + 3) * tail
            end
        end
        i = 0
        q = buffer
        while i < n:
            call __lsl_qbe_store8(q, __lsl_qbe_lshr(s0 * inverse + 8388608, 24))
            call __lsl_qbe_store8(q + 1, __lsl_qbe_lshr(s1 * inverse + 8388608, 24))
            call __lsl_qbe_store8(q + 2, __lsl_qbe_lshr(s2 * inverse + 8388608, 24))
            gone = i - r
            if gone < 0:
                gone = 0
            end
            come = i + r + 1
            if come > last:
                come = last
            end
            po = start + gone * s
            pc = start + come * s
            s0 = s0 + __lsl_qbe_load8(pc) - __lsl_qbe_load8(po)
            s1 = s1 + __lsl_qbe_load8(pc + 1) - __lsl_qbe_load8(po + 1)
            s2 = s2 + __lsl_qbe_load8(pc + 2) - __lsl_qbe_load8(po + 2)
            if four:
                call __lsl_qbe_store8(q + 3, __lsl_qbe_lshr(s3 * inverse + 8388608, 24))
                s3 = s3 + __lsl_qbe_load8(pc + 3) - __lsl_qbe_load8(po + 3)
            end
            q = q + ch
            i = i + 1
        end
        if s == ch:
            call __lsl_qbe_call3(__lsl_symbol("memcpy"), start, buffer, n * ch)
        else:
            i = 0
            q = buffer
            p = start
            while i < n:
                if four:
                    call __lsl_qbe_store32(p, __lsl_qbe_load32(q))
                else:
                    call __lsl_qbe_store16(p, __lsl_qbe_load16(q))
                    call __lsl_qbe_store8(p + 2, __lsl_qbe_load8(q + 2))
                end
                q = q + ch
                p = p + s
                i = i + 1
            end
        end
        line = line + 1
    end
    return 0
end

# Jádro sytosti: red = bajtový offset červené (2 u cairo, 0 u GdkPixbuf),
# premultiplied = barvy jsou předem vynásobené alfou (strop je alfa pixelu).
function saturate_pixels(data, width, height, stride, channels, red, premultiplied, factor):
    base = Int(data)
    w = Int(width)
    h = Int(height)
    st = Int(stride)
    ch = Int(channels)
    ro = Int(red)
    bo = 2 - ro
    if w <= 0 or h <= 0 or (ch != 3 and ch != 4):
        return 0
    end
    clamp_alpha = Bool(premultiplied) and ch == 4
    # Faktor 0–256: nad tím už je každá barva na mezi a součin by přetekl.
    amount = Float(factor)
    if amount < 0.0:
        amount = 0.0
    end
    if amount > 256.0:
        amount = 256.0
    end
    f = Int(amount * 256.0)
    y = 0
    while y < h:
        p = base + y * st
        stop = p + w * ch
        while p < stop:
            cr = __lsl_qbe_load8(p + ro)
            cg = __lsl_qbe_load8(p + 1)
            cb = __lsl_qbe_load8(p + bo)
            top = 255
            if clamp_alpha:
                top = __lsl_qbe_load8(p + 3)
            end
            luma = __lsl_qbe_ashr(cr * 77 + cg * 150 + cb * 29, 8)
            cr = luma + __lsl_qbe_ashr((cr - luma) * f, 8)
            cg = luma + __lsl_qbe_ashr((cg - luma) * f, 8)
            cb = luma + __lsl_qbe_ashr((cb - luma) * f, 8)
            if cr < 0:
                cr = 0
            end
            if cr > top:
                cr = top
            end
            if cg < 0:
                cg = 0
            end
            if cg > top:
                cg = top
            end
            if cb < 0:
                cb = 0
            end
            if cb > top:
                cb = top
            end
            call __lsl_qbe_store8(p + ro, cr)
            call __lsl_qbe_store8(p + 1, cg)
            call __lsl_qbe_store8(p + bo, cb)
            p = p + ch
        end
        y = y + 1
    end
    return 0
end

# GdkPixbuf RGBA není předem vynásobený alfou: před rozmazáním se barvy
# vynásobí alfou a po něm vydělí, jinak průhledné pixely (často černé)
# ztmaví okraje.
function premultiply_pixels(data, width, height, stride):
    base = Int(data)
    w = Int(width)
    h = Int(height)
    st = Int(stride)
    y = 0
    while y < h:
        p = base + y * st
        stop = p + w * 4
        while p < stop:
            a = __lsl_qbe_load8(p + 3)
            if a != 255:
                call __lsl_qbe_store8(p, __lsl_qbe_udiv(__lsl_qbe_load8(p) * a + 127, 255))
                call __lsl_qbe_store8(p + 1, __lsl_qbe_udiv(__lsl_qbe_load8(p + 1) * a + 127, 255))
                call __lsl_qbe_store8(p + 2, __lsl_qbe_udiv(__lsl_qbe_load8(p + 2) * a + 127, 255))
            end
            p = p + 4
        end
        y = y + 1
    end
    return 0
end

function unpremultiply_pixels(data, width, height, stride):
    base = Int(data)
    w = Int(width)
    h = Int(height)
    st = Int(stride)
    y = 0
    while y < h:
        p = base + y * st
        stop = p + w * 4
        while p < stop:
            a = __lsl_qbe_load8(p + 3)
            if a == 0:
                call __lsl_qbe_store8(p, 0)
                call __lsl_qbe_store8(p + 1, 0)
                call __lsl_qbe_store8(p + 2, 0)
            elif a != 255:
                half = __lsl_qbe_lshr(a, 1)
                call __lsl_qbe_store8(p, min(__lsl_qbe_udiv(__lsl_qbe_load8(p) * 255 + half, a), 255))
                call __lsl_qbe_store8(p + 1, min(__lsl_qbe_udiv(__lsl_qbe_load8(p + 1) * 255 + half, a), 255))
                call __lsl_qbe_store8(p + 2, min(__lsl_qbe_udiv(__lsl_qbe_load8(p + 2) * 255 + half, a), 255))
            end
            p = p + 4
        end
        y = y + 1
    end
    return 0
end
