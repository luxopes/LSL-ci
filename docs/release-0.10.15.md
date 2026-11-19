# Release LSL 0.10.15

Vydáno 19. 11. 2026. Backend LuxIR 0.4.4 (beze změny).

Jen oprava jedné chyby a rozšíření povinné diferenciální kontroly.
Žádné optimalizace ani jiné změny chování.

## Co se změnilo

1. **Oprava: dynamické `==` a `!=` mezi Floatem a Intem 0 nebo `False`**
   (chyba od 0.10.12). Ve veřejném programu skončilo porovnání hodnoty typu
   Any, která je za běhu Float, s nulou chybou `TypeError: typed variable
   requires Int, got None`. Příklad: `if base == 0:` ve funkci, kde
   parametr nemá statický typ, typicky ve větvi `if type(x) == "Int":`.
   V LuxAI kvůli tomu `rich_expr` vracel u mocnin a hypotéky „invalid
   formula“.
   Příčina je v `__lsl_equal` (`compiler/pure/dynamic_stdlib.lsl`) z opravy
   přesného porovnání Int/Float v 0.10.12. Typovaná deklarace
   `Int(x) = __lsl_int_any(...)` dostala kontrolu typu a rozbalený Int 0
   (stejně jako `False`) má typ None. Deklarace teď používá `Int(...)`, které
   vrací staticky Int bez kontroly. Změnily se dva řádky.
2. **Diferenciální kontrola** má nový test `differential_equal_conformance`
   (491 řádků): dynamická rovnost Any Float/Int/Bool/None/String/List
   s literály (`0`, `0.0`, `-0.0`, `1`, `True`, `False`, `None`, `"0"`)
   i navzájem, také ve větvích `type(...) ==`. Test je zařazený
   v `tools/release/differential_check.py` i v `lsl-test qbe`.

## Co se ověřilo

- Chyba reprodukována na 0.10.12, 0.10.13 a 0.10.14 minimálním programem;
  0.10.11 dává správný výsledek. S opravou `rich_expr.compute` hypotéky
  ve veřejném programu = 15921.801618684141 (jako 0.10.10).
- `differential_equal_conformance`: s opravou shodný s 0.10.10, vydaná
  0.10.14 na něm skončí chybou. Kontrola z 0.10.14 chybu nezachytila,
  protože její testy neobsahovaly dynamické porovnání Floatu s nulou.
- `differential_check.py`: 5 testů, 2492 řádků, jediná povolená odchylka
  (0.10.12 `in`).
- Ostatní ověření v `tests/release/0.10.15/README.md`.

## Mimo LSL

Test LuxAI `test_safe_core` má vlastní chybu: program s hlavičkou
`# lsl: internal-abi` předává veřejnému modulu `rich_expr` slovník
s rozbalenými Inty. Selhává tím i na 0.10.10 a oprava patří do testu LuxAI,
ne do LSL.

## Známá omezení

Beze změny proti 0.10.14.
