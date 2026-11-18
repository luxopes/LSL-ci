# Release LSL 0.10.12

Vydáno 18. 11. 2026. Backend LuxIR 0.4.4 (beze změny).

Opravné a bezpečnostní vydání podle externí kontroly kódu (nálezy předal
správce LuxOS). Každý nález byl reprodukován na 0.10.10/0.10.11 a má
regresní test, který na staré verzi selže.

## Bezpečnost

- **`tls.client` bez `server_name` při `verify_system`** ověřil jen řetěz
  certifikátů, ne jméno: prošel platný certifikát pro jakoukoli doménu
  (dokumentace tvrdila opak). Teď `TLSError` „server_name is required“.
  `server_name` s IP adresou porovná IP v certifikátu (bez SNI).
  Ve stdlib tls.client nikdo bez jména nevolá (`http` jde přes curl).
- **Balíčky z registru nepřepíšou vestavěné moduly.** Při instalaci LSL do
  `~/.local` je stdlib v témž adresáři jako knihovny z registru, takže
  odpověď registru `tls.lsl` nebo `fd.lsl` by vestavěný modul nahradila.
  `lsl install` odmítne jméno vestavěného modulu (i jako závislost).
- **`float_matmul`**: součin rozměrů mohl přetéct (m = 2^62 + 1), kontrola
  délek prošla a smyčka zapisovala za výsledek (SIGSEGV). Teď `ValueError`.
- **Neplatné UTF-8 ve Stringu**: index, výřez, `list()` a `strip` počítaly
  šířku znaku z úvodního bajtu a četly za konec dat (např. osamělý bajt
  0xE0). Znak je teď všude bajt a pokračovací bajty za ním do konce dat,
  stejně jako `len()` a cyklus `for`; pokračovací bajty na začátku
  nepatří žádnému znaku.
- **HTTP server**: přechodná chyba `accept` (ECONNABORTED, EMFILE, ENFILE,
  ENOBUFS, ENOMEM, EPROTO) ukončila pracovní vlákno a v jednovláknovém
  režimu celý server; teď se pokračuje (při došlých deskriptorech po
  100 ms). Hlavička musí dorazit do 10 s a tělo průměrně aspoň 16 KiB/s,
  jinak `408` (dosud jen 5 s na jedno čtení: pomalý klient držel spojení
  hodiny). Tělo požadavku má bez `set_body_limit` strop 16 MiB (dosud
  neomezené); `set_body_limit(0)` vrátí neomezené, odpovědi beze změny.
- **mDNS** (vlastní responder): datagramy od odesílatelů mimo místní
  podsíť se ignorují (RFC 6762 11). Dosud dostaly odpověď, u legacy
  unicastu na libovolnou adresu, a jejich záznamy šly do mezipaměti.
- **`os.which`**: prázdná položka PATH už neznamená aktuální adresář
  (výslovná `.` ano).

## Správnost

- **`x in seznam`/n-tice** používá stejnou rovnost jako `==`:
  `(1, 2) in [(1, 2)]`, `2 in [2.0]` a `1.0 in [1]` dávaly False.
- **Int proti Float přesně**: `9007199254740993 == 9007199254740992.0`
  bylo True (převod Int na Float zaokrouhluje nad 2^53); totéž `<`, `>`
  a dynamické porovnání. Float 2^63 je větší než každé Int.
- **`range` s krokem u konce Int64** (`range(M - 5, M, 3)`) nikdy
  neskončil: krok přetekl na druhou stranu. Přetečení teď smyčku ukončí.
- **Mazání ze slovníku** nepřehashuje celý index (posun zpět v lineárním
  sondování); smazání poslední položky je O(1). Mazání od začátku zůstává
  O(n) na položku (pole drží pořadí vložení), asi 1,9× rychlejší.

## Známá omezení (další vydání)

- Hluboká rekurze (desítky tisíc volání) skončí SIGSEGV bez
  `RecursionError` a bez vyprázdnění bufferovaného stdout.
- Index registru balíčků není podepsaný (hash ze stejného zdroje jako
  balíček); manifest `lsl update` nemá platnost (podepsaný kanál zůstává
  na 0.10.6, podpisový klíč na tomto stroji není).

## Ověření

Podrobnosti v `tests/release/0.10.12/README.md`.
