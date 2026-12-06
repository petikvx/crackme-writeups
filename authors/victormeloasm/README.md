# victormeloasm

Auteur local : **`victormeloasm`** (site : [victormeloasm](https://crackmes.one/user/victormeloasm)).

Voir [`author.yml`](author.yml) · [`catalog.yml`](catalog.yml).

## Progression

| # | Titre | ID | Plateforme | Solution |
|---|---|---|---|---|
| 1 | [Froggate II: Croackpocallypse](6aa471e83b246e477b6c0be7/) | [`6aa471e8…`](https://crackmes.one/crackme/6aa471e83b246e477b6c0be7) | Linux ELF64 | **pending** — `transform(serial)==mask` ; inv. transform TBD |
| 2 | [Simple Frog](6aae098bcab6678aefe9de31/) | [`6aae098b…`](https://crackmes.one/crackme/6aae098bcab6678aefe9de31) | Linux ELF64 | **solved** — HWID `petik`→SHA-256(blob souris/temps/moniteur) |
| 3 | [Orbiyal Relay](6afbe8004b6d53e8802ed677/) | [`6afbe800…`](https://crackmes.one/crackme/6afbe8004b6d53e8802ed677) | Linux ELF64 | **solved** — keygen : `petik`→`D61353CD-38AD8806-6D1E04F5-76AB1026` (SHA-256 + ARX, z3) |
| 4 | [Froggy CracMe](697fb4aae04ca145cd9d13ce/) | [`697fb4aa…`](https://crackmes.one/crackme/697fb4aae04ca145cd9d13ce) | Linux ELF64 | **solved** — keygen : `petik`→`f4797739-da3dca7d-42fd1841-525de4a3` (FNV-1a + splitmix, z3) |

## Ajouter un crackme

```bash
./scripts/add-crackme.sh --author victormeloasm <id-ou-url>
```
