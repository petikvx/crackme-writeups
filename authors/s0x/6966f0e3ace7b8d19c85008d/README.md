# s0x's 4-Stage

| | |
|---|---|
| **ID** | [`6966f0e3ace7b8d19c85008d`](https://crackmes.one/crackme/6966f0e3ace7b8d19c85008d) |
| **Auteur (site)** | s0x |
| **Auteur (local)** | s0x |
| **SHA-256** | `d0ba1b5ef59ed957dc973a344a441ef18a0c05bbe5e76e868b381bb88b1749f8` |

## Origine

- Page : https://crackmes.one/crackme/6966f0e3ace7b8d19c85008d
- Download : https://crackmes.one/download/crackme/6966f0e3ace7b8d19c85008d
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

Mot de passe : **`60odj0b!`** (`60odk0b!` marche aussi) — `tools/4stage-solve.py --check`.

## Comment on trouve

PE32+ console MSVC C++ (Windows, teste sous Wine). Les chaines `Stage 1..4 failed`, `Password must be 8 characters long!`
menent a `main` (`0x140002350`) : `srand(time)`, puis `g_rand = rand()` (`0x140035b20`) et `g_mask = rand() & 0x1835` (`0x140035b24`).
Apres lecture d'une ligne de 8 caracteres, `check` (`0x140002050`) decoupe le mot de passe en 4 paires :

| Etage | Octets | Calcul | Attendu | Resultat |
|---|---|---|---|---|
| 1 | p[0:2] | `strtol(p[0:2],10)` puis `rol(al,7)` (`0x140001ef0`) | `0x1e` | `al = 0x3c` → `60` |
| 2 | p[2:4] | `c[i] = (7*i ^ p[i]) + i`, mot little-endian | `0x646f` | `od` |
| 3 | p[4:6] | `((p5<<7) \| (p4>>1)) & g_rand` | `g_rand & 0x1835` | valeur `0x1835` exacte pour tout `rand()` → `j0` |
| 4 | p[6:8] | lo=`rol(p6+3,1)`, hi=`rol(p7^0x5a,2)` | `0xedca` | `b!` |

L'etage 3 depend de `rand()` : la seule facon de reussir a coup sur est que la valeur calculee vaille exactement `0x1835`
(sur 15 bits), soit `p5 = 0x30` et `p4>>1 = 0x35`.
