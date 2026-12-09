# noaddress's Dying To Code

| | |
|---|---|
| **ID** | [`69bff35af2d49d8512f64b25`](https://crackmes.one/crackme/69bff35af2d49d8512f64b25) |
| **Auteur (site)** | noaddress |
| **Auteur (local)** | noaddress |
| **SHA-256** | `f5e9c7b8fe2c06033569104af742363f6721b0397cfda1b163f5f72d7b34a898` |

## Origine

- Page : https://crackmes.one/crackme/69bff35af2d49d8512f64b25
- Download : https://crackmes.one/download/crackme/69bff35af2d49d8512f64b25
- ZIP password : `crackmes.one`

Voir [`ORIGIN.yml`](ORIGIN.yml).

## Contenu

```
original/   # binaire d'origine
analysis/   # IDA, screenshots
tools/      # solveur, recon
```

## Status

- [x] reverse
- [x] write-up
- [x] solveur

## Solution

**Serial (bucket contenant 1999-01-01 23:00 UTC) : `8fuf2787zdzzg2wwucjyndkwj`**, confirmé par `original/verify_hash.py` (sha256^500000 = `23df4577…`, « correct »).

Lancement : variable d'environnement `C4tCh_m3=_1F_y0U_c4N`, puis `dtc777.exe 8fuf2787zdzzg2wwucjyndkwj` → `ok` (horloge dans le bon bucket).

## Write-up

PE32+ de 9,7 Ko, imports minimaux (GetCommandLineA, GetEnvironmentVariableA, ReadFile, WriteFile, ExitProcess), sauts opaques et VM direct-threaded (handlers chaînés par `jmp rax`, slots de registres permutés via les octets `+0xd0..0xdd` de l'état).

1. **Gate env** : lecture de `C4tCh_m3`, comparée octet par octet à une chaîne déchiffrée à la volée : `_1F_y0U_c4N`.
2. **Temps** : lecture directe de `KUSER_SHARED_DATA.SystemTime` (`0x7ffe0014`), quantifiée en gros buckets qui seedent l'état (mixages splitmix64/fmix64).
3. **Format** : 25 caractères. Les 20 premiers appartiennent à l'alphabet base32 perso `8k2m9x4q5p7dv3r6twfycjnbghazsue1` (table déchiffrée par XOR) ; les 5 derniers sont un checksum calculé depuis l'état, comparé caractère par caractère.
4. **Vérif finale** : deux accumulateurs de 50 bits (2×25 bits) comparés à des cibles dérivées de l'état. Le caractère i n'influe que sur les bits ≥ 5·i de son accumulateur (chars 0–9 → acc1, chars 10–19 → acc2) : structure triangulaire, on résout donc caractère par caractère (32 essais chacun), sans bruteforce global.

Le solveur `tools/dtc777-solve.py` émule le binaire avec Unicorn (IAT hookée, KUSER_SHARED_DATA fixée au 1999-01-01 23:00 UTC, env injectée), fixe les 20 caractères 5 bits par 5 bits, récupère le checksum attendu puis vérifie `ok`.

```
python3 tools/dtc777-solve.py            # → 8fuf2787zdzzg2wwucjyndkwj / ok
python3 tools/dtc777-solve.py --check 8fuf2787zdzzg2wwucjyndkwj
```
