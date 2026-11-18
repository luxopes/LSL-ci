# chr() přijímá jen 0..0x10FFFF; dosud chr(-1) vytvořil neplatnou UTF-8
# a chr(2^32 + 65) znak "A". Hranice UTF-8 kódování: 1-4 bajty.
for value in [0, 65, 127, 128, 2047, 2048, 65535, 65536, 1114111, 1114112, -1, 4294967361, -9223372036854775807]:
    try:
        text = chr(value)
        print value, len(text), ord(text)
    else:
        print value, String(last_error()).startswith("ValueError: chr() argument not in range")
    end
end
dynamic = ["1114112"]
try:
    print chr(Int(dynamic[0]))
else:
    print "dynamic", String(last_error()).startswith("ValueError")
end
