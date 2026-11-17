# gfx.raster_blur a raster_saturate: alfa pixelů z cairo (0xAARRGGBB) se
# zachová, obří poloměr je rychlý, faktor sytosti se omezí.
load gfx

function make(count, value):
    result = IntArray()
    position = 0
    while position < count:
        result.append(value)
        position += 1
    end
    return result
end

# Poloprůhledná červená předem vynásobená alfou: 0x80800000.
pixels = make(64, 2155872256)
call gfx.raster_blur(pixels, 8, 8, 2)
print pixels[0], pixels[63]
call gfx.raster_saturate(pixels, 8, 8, 1.0)
print pixels[0]
call gfx.raster_saturate(pixels, 8, 8, 1e300)
print pixels[0]

# Půlka bílá, půlka černá, bez alfy (gfx): hrana se smíchá, alfa zůstane 0.
edge = make(16, 0)
index = 0
while index < 16:
    if index % 4 < 2:
        edge[index] = 16777215
    end
    index += 1
end
call gfx.raster_blur(edge, 4, 4, 1)
print edge[0], edge[1], edge[2], edge[3], edge[0] >> 24

start = monotonic()
call gfx.raster_blur(edge, 4, 4, 2000000000)
print monotonic() - start < 5.0, edge[0] == edge[15], edge[0] > 0
call gfx.raster_blur(edge, 4, 4, 2.5)
call gfx.raster_blur(edge, 3, 6148914691236517206, 2)
print "done"
