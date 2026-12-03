# Instalace a původ LSL knihoven

Od 0.8.2 jsou `gfx`, `x11`, `wayland`, `display`, `input`, `ui` a `css`
volitelné balíčky. Například `lsl install ui` ověří a nainstaluje také
`gfx` a `input`. První řádek `# lsl: requires NAME ...` je součástí
hashovaného zdroje; klient zpracovává závislosti teprve po ověření SHA-256.
Odmítne neplatná jména, cykly a příliš hluboký/velký graf. Jednotlivé
balíčky se instalují atomicky, ale při selhání rodiče mohou již ověřené
závislosti zůstat. Instalační skripty se nepoužívají. Pro tuto funkcionalitu
nejprve aktualizujte samotné LSL na 0.8.2.

LSL umí instalovat jednosouborové zdrojové moduly bez sudo a uchovává
jejich ověřený původ:

```text
lsl install textkit
lsl update textkit
lsl install --config libraries.conf
lsl origin
lsl origin textkit
lsl list
lsl check textkit
lsl search text
lsl install --tui
```

Od 0.8.0 je k dispozici offline inventář (`list`, `check`), vyhledávání
v katalogu (`search`) a interaktivní TUI s filtrem, označením a potvrzením
instalací. Přehled rozlišuje bundled a uživatelské moduly. Podrobnosti a
návratové stavy: [CLI a balíčky](https://git.lux-ai.cz/LuxAI/LSL-Web/src/branch/main/public/17-cli-and-packages.md).

Výchozí endpoint je:

```text
https://lsl.lux-ai.cz/packages
```

Pro jméno `textkit` klient stáhne `textkit.lsl`, `textkit.sha256` a u podepsaného
registru `textkit.lsl.sig`. Jméno musí
odpovídat `[a-z][a-z0-9_]{0,63}`, takže nemůže opustit cílový adresář ani vložit
volbu procesu.

## Instalační postup

Klient:

1. povolí HTTPS; nezabezpečené HTTP přijme pouze pro číselný loopback
   `127.0.0.1` při lokálním testu (nikoli přes měnitelný DNS/NSS název); diskless LuxOS bez curlu smí použít
   certificate-checking BusyBox wget pouze pro přesný produkční endpoint;
2. přes přímé argv volání transportu přijme nejvýše 1 MiB zdroje a stáhne SHA-256;
3. odmítne prázdný zdroj, NUL byte a neplatný SHA-256. U podepsaného registru ověří
   podpis názvu a SHA-256 souboru Ed25519 před zpracováním závislostí;
4. zapíše skrytý staging soubor a ověří jeho hash přes `sha256sum`;
5. spustí `lsl compile` nad staging zdrojem, takže syntakticky nebo linkově
   neplatná knihovna se nenainstaluje;
6. vytvoří přísně parsovaný `NAME.lsl.origin` sidecar se jménem, normalizovaným
   registry originem, přesnou source URL a ověřeným SHA-256;
7. nastaví mód `0644`, vezme per-package kernel lock a atomickým `mv` nahradí
   provenance a zdroj; lock soubor nesmí být symlink ani speciální soubor.

`lsl origin` bez jména vypíše aktivní registry URL. `lsl origin NAME` pod
stejným zámkem přečte sidecar, znovu spočítá SHA-256 instalovaného zdroje a až
po shodě vypíše pole `name`, `origin`, `source` a `sha256`; síť přitom
nekontaktuje. Ruční změna zdroje nebo přerušený dvoufázový commit proto skončí
chybou integrity. Balíček instalovaný starší verzí sidecar nemá a musí se
nejdřív aktualizovat pomocí LSL 0.7.

`lsl update NAME` nejdřív vyžaduje existující cílový modul a potom používá
stejné ověření, zkušební překlad a atomickou náhradu jako instalace.
Bez názvu knihovny `lsl update` spouští [podepsaný updater samotného LSL](updates.md).

`lsl install --config FILE` načte nejvýše 64 KiB a 256 položek. Soubor používá
LF a tisknutelnou ASCII podmnožinu UTF-8, obsahuje přesně jeden validní název na
řádek a může obsahovat prázdné řádky nebo komentáře začínající `#`. Duplicitní či
neplatná položka se odmítne ještě před prvním downloadem. Například:

```text
# Development libraries
textkit
statkit
```

Cíl je:

```text
~/.local/lib/lsl/stdlib/NAME.lsl
```

Zdroj vedle hlavního programu, compiler interní moduly a built-in/system
`stdlib` mají před uživatelským adresářem přednost. Balíček proto nemůže
přepsáním například `time.lsl` zastínit standardní modul.

## Jiný registr

Základní URL lze pro jeden proces změnit:

```text
LSL_REGISTRY=https://example.org/lsl lsl install mylib
```

Vzdálená URL musí být HTTPS a nesmí obsahovat whitespace, řídicí znaky, query
ani fragment. Pro vlastní registr nastavte `LSL_REGISTRY_PUBLIC_KEY` na 64
malých hexadecimálních číslic veřejného klíče Ed25519 získaného nezávisle na
registru. Bez tohoto nastavení vlastní registr dál používá HTTPS a SHA-256.

Vývojový klient vyžaduje podpisy v oficiálním registru. Ověřuje je samostatným
veřejným klíčem vestavěným v klientu. Stejnou kontrolu používá `lsl search`
pro `catalog.json`. Chybějící nebo neplatný podpis ukončí operaci s chybou.
Vydané klienty do verze 0.11.2 obslouží stejné `.lsl` a `.sha256` soubory.

Podpis je 64 bajtů Ed25519 zapsaných jako 128 malých hexadecimálních číslic.
Podepisovaná zpráva obsahuje tři řádky zakončené LF (`\n`), včetně posledního
řádku. První je `LSL-PACKAGE-REGISTRY-V1`, druhý přesný název souboru a třetí
jeho SHA-256 v malých hexadecimálních číslicích. Podpisy ověřují vydavatele a
integritu, ale samy nezabraňují opětovnému podání starého platného balíčku.
