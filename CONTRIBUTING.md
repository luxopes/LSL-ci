# Jak přispět do LSL

- Chybu otevřete v [Issues na Forgejo](https://git.lux-ai.cz/LuxAI/LSL/issues).
  Přiložte `lsl version`, operační systém, architekturu, příkaz a co nejmenší
  `.lsl` soubor s očekávaným a skutečným výstupem.
- Na Linuxu x86_64 s Pythonem 3, GNU binutils, OpenSSL a `curl` spusťte
  `bash tools/ci/linux-bootstrap.sh`. Přeloží kompilátor ze zabaleného bootstrapu,
  porovná dva po sobě sestavené stupně a spustí konformní testy.
- K opravě běhové chyby přidejte reprodukci do `tests/`. K návrhu jazyka přidejte
  krátkou ukázku použití a pošlete změnu přes pull request do `main`.

Podrobnější postup je v [příručce pro vývoj překladače](docs/compiler-development.md).
Zdroj webu a manuálu je v [LSL-Web](https://git.lux-ai.cz/LuxAI/LSL-Web).
Knihovny registru mají vlastní repozitář [LSL-Packages](https://git.lux-ai.cz/LuxAI/LSL-Packages).
