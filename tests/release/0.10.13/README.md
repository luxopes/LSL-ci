# LSL 0.10.13 — release evidence

Opravné vydání podle závěrečného auditu LuxOS (nálezy LSL-RT-01 až 06).

## Nálezy a regresní testy

| Nález | Verdikt | Test |
|---|---|---|
| LSL-RT-01 Float z `%`/`//` do lokální proměnné | skutečný (0.10.11–0.10.12), opraveno | `tests/float_divmod_local_conformance` (120 kombinací, očekávaný výstup z 0.10.10; stará verze vypíše adresy) |
| LSL-RT-02 `tls` zápis po resetu → SIGPIPE | skutečný (čtení s ECONNRESET, pak zápis), opraveno | `tests/gnu/tls_conformance` (+3 řádky; stará verze exit 141) |
| LSL-RT-03 dict delete odpředu, sort 200k Stringů | sort opraveno (6,6 → 0,7 s), dict odloženo | `tests/sort_large_conformance` (výstup z Pythonu) |
| LSL-RT-04 `chr()` mimo rozsah | skutečný, opraveno (`ValueError`) | `tests/chr_range_conformance` (výstup z Pythonu) |
| LSL-RT-05 `unixsock` sendmsg bez MSG_NOSIGNAL | skutečný, opraveno (Linux ověřen, macOS jen kódem) | `tests/unixsock_fd_passing_conformance` (+1 řádek; stará verze exit 141) |
| LSL-RT-06 `writefile` neatomický, `write_file` + `mv -f` do adresáře | `write_file` opraveno; `writefile` záměrně na místě, zdokumentováno | `tests/system_os_conformance` (+3 řádky) |

## Hledání rozsahu LSL-RT-01

- Mezikód ukázal `rt_runtime_unbox_dynamic_int` + `itof` na výsledek
  `__lsl_public_mod_dyn`: odvozený návratový typ pomocné funkce je Int,
  přestože vrací box Int nebo Float. Před 0.10.11 se slovo kopírovalo beze
  změny, proto se chyba neprojevila.
- Generované testy proti 0.10.10: 270 kombinací `+ - * / % //` se 7 druhy
  operandů (lokální Float/Int, Any Float/Int/Bool, literály) včetně
  složeného přiřazení; 68 výrazů s vestavěnými funkcemi, metodami, třídou,
  podmíněným výrazem a funkcemi vracejícími Int i Float. Rozdíly jen u
  `%`/`//`, po opravě žádné.

## Ověření

- `build.json`: `build_release.py` se `--seed` (nové generování kódu),
  frontend i backend fixed point bajtově shodné. Runtime 12 cílů přeložený
  dvakrát, bajtově shodný a beze změny proti 0.10.12 (zdroj runtime se
  neměnil).
- Úplná sada `tests/lsl-test qbe ./compiler/lslc` prošla. Bundly:
  `wasm32-wasi` 102 z 102; `linux-x86_64-gnu` 136 ze 137 (jediné selhání
  `gio_conformance` „Features is a list“ je prostředí stroje jako u
  předchozích vydání).
- Neprovedeno: nativní běh balíků pro arm64, Windows a macOS (včetně
  `SO_NOSIGPIPE` v `unixsock` na macOS), podpis kanálu `lsl update`.
