# Neplatné UTF-8 ve Stringu (z bajtů): index, výřez, for, list() a strip
# počítají znaky stejně jako len() a nečtou za konec dat (0.10.12).
function text(values):
    data = ByteArray()
    for value in values:
        data.append(value)
    end
    return __lsl_text_from_bytes(data, 0, len(data))
end

function codes(value):
    out = []
    for index in range(__lsl_text_byte_length(value)):
        out.append(__lsl_text_byte(value, index))
    end
    return out
end

function show(label, value):
    pieces = []
    for character in value:
        pieces.append(codes(character))
    end
    indexed = []
    for index in range(len(value)):
        indexed.append(codes(value[index]))
    end
    print label, len(value), pieces == indexed, indexed, codes(value[0:len(value)]), codes(value[1:len(value)])
end

# Úvodní bajt trojbajtové sekvence na konci (chybí pokračovací bajty).
call show("truncated end", text([97, 224]))
# Úvodní bajt čtyřbajtové sekvence následovaný ASCII.
call show("lead then ascii", text([240, 98, 99, 100]))
# Pokračovací bajty na začátku nepatří žádnému znaku.
call show("leading continuation", text([128, 129, 97, 98]))
# Příliš mnoho pokračovacích bajtů za úvodním bajtem.
call show("long run", text([195, 169, 128, 128, 120]))
print "strip", codes(text([32, 224, 32]).strip()), codes(text([32, 97, 240]).rstrip())
print "negative", codes(text([97, 224])[-1]), codes(text([240, 98])[-1])
