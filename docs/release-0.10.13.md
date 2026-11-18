# Release LSL 0.10.13

Vydáno 18. 11. 2026. Backend LuxIR 0.4.4 (beze změny).

Opravné vydání podle závěrečného auditu LuxOS. Hlavní oprava se týká chyby
z 0.10.11: Float z `%` nebo `//` uložený do lokální proměnné byl nesmysl.

## Správnost

- **`%` a `//` s Float do lokální proměnné** (0.10.11, 0.10.12): ve funkci
  dalo `a = f % 2.0` nebo `a = 1.0 + f // 2.0` místo výsledku adresu objektu
  převedenou na Float (např. `25684369481304.0`). Pomocná funkce vrací Int
  nebo Float, překladač ale jejímu výsledku přiřadil typ Int. Nová
  optimalizace lokálních Floatů z 0.10.11 pak hodnotu převedla jako celé
  číslo. Výsledek má teď typ Float, pokud je některý operand Float, jinak
  Any. Ověřeno proti 0.10.10 na 270 kombinacích operátorů `+ - * / % //` a typů
  operandů a na 68 výrazech s vestavěnými funkcemi, metodami a podmínkami.
  Rozdíl byl jen u `%` a `//`.
- **`chr()` mimo 0..0x10FFFF** je `ValueError`. Dosud `chr(-1)` vytvořil
  neplatnou UTF-8 a `chr(2^32 + 65)` dal `"A"`.

## Odolnost

- **`tls`: zápis po resetu spojení** nesmí ukončit proces. OpenSSL píše do
  soketu přes `write()`: po čtení, které skončilo resetem, poslal další
  zápis (například `smtp.quit` po chybě) SIGPIPE a proces skončil s kódem 141
  bez vyprázdnění stdout. SIGPIPE je teď kolem volání OpenSSL ve vlákně
  zablokovaný a signál vzniklý zápisem se spotřebuje. Volající dostane
  `TLSError` (`Broken pipe`). Signál, který čekal už před voláním, zůstane.
- **`unixsock`**: zápis klientovi, který se odpojil, vrátí `-EPIPE`; dosud
  SIGPIPE ukončil server. Linux používá `MSG_NOSIGNAL`, macOS `SO_NOSIGPIPE`
  na přijatém soketu.
- **`system.write_file`** odmítne cíl, který je adresářem nebo odkazem na
  adresář (`SystemError`). Dosud ho `mv -f` přesunul dovnitř adresáře.
  Dokumentace teď výslovně uvádí, že `writefile` zapisuje na místě: přerušený
  zápis nechá soubor neúplný. Tak to musí zůstat kvůli zápisům do `/proc`
  a `/sys`; atomickou náhradu dělá `system.write_file`.

## Výkon

- **`sorted()` a `sort()`**: 200 000 Intů 2,6 s → 0,7 s, 200 000 Stringů
  6,6 s → 0,7 s. Řazení indexovalo seznam typu `Any`, takže každý index nad
  1023 vytvořil objekt a GC opakovaně procházel celé pole. Stringy se teď
  porovnávají po bajtech UTF-8 (stejné pořadí jako podle kódových bodů), ne
  přes nový String pro každý znak.

## Známá omezení

- Mazání ze slovníku od začátku zůstává O(n) na položku (index se po každém
  smazání prochází celý): 50 000 klíčů 24 s. Oprava vyžaduje změnu rozložení
  slovníku.
- Z 0.10.12 trvá: hluboká rekurze skončí SIGSEGV bez `RecursionError`, index
  registru balíčků není podepsaný, manifest `lsl update` nemá platnost.

## Ověření

Podrobnosti v `tests/release/0.10.13/README.md`.
