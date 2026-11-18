# sorted()/sort() nad velkými seznamy (index nad sdílenými boxy) a Stringy
# po bajtech UTF-8 (= pořadí kódových bodů). Očekávaný výstup z Pythonu.
function lcg(state):
    return (state * 6364136223846793005 + 1442695040888963407) % 9223372036854775807
end

function numbers(count):
    items = []
    state = 12345
    for index in range(count):
        state = lcg(state)
        items.append(state % 2000001 - 1000000)
    end
    return items
end

function checksum(items):
    total = 0
    for index in range(len(items)):
        total = (total * 31 + items[index] * (index % 7 + 1)) % 1000000007
    end
    return total
end

big = numbers(30000)
ordered = sorted(big)
print len(ordered), ordered[0], ordered[len(ordered) - 1], checksum(ordered)
print checksum(big)
call big.sort()
print checksum(big) == checksum(ordered)

words = ["zebra", "Zebra", "apple", "", "a", "ab", "aa", "éclair", "ezh", "žluť", "z", "日本", "😀", "Ω", "~", "ÿ", "ā", "abc", "ab"]
print sorted(words)
texts = []
for value in numbers(5000):
    texts.append("k" + String(value))
end
sorted_texts = sorted(texts)
print sorted_texts[0], sorted_texts[2500], sorted_texts[4999]

mixed = [3, 1.5, -2, 2.0, True, 0, -0.5, 10000000000000001]
print sorted(mixed)
try:
    print sorted([1, "a"])
else:
    print String(last_error()).startswith("TypeError")
end
print sorted([]), sorted([5]), sorted((3, 1, 2))
