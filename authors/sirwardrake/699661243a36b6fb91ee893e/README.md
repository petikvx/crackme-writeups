# SirWardrake's GrannysQuest

| | |
|---|---|
| **ID** | [`699661243a36b6fb91ee893e`](https://crackmes.one/crackme/699661243a36b6fb91ee893e) |
| **Auteur (site)** | SirWardrake |
| **Auteur (local)** | sirwardrake |
| **SHA-256** | `1ba4c6fac77457033fe92b094b41c0e72efc6f073ab19b87140c77f9bcd192cf` |

## Origine

- Page : https://crackmes.one/crackme/699661243a36b6fb91ee893e
- Download : https://crackmes.one/download/crackme/699661243a36b6fb91ee893e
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
- [x] solveur (keygen)

## Solution

`tools/grannysquest-keygen.py [nom] --check`. Pour `petik` :

| Jour | Saisie | Valeur |
|---|---|---|
| 1 | B-Day | `01011940` (toute chaine de 8 chiffres dont la somme ASCII = 400) |
| 2 | Manufacturer | `Wobble-Wheels-Unlimited` |
| 3 | Name / code | `petik` → `610341812155` |
| 4 | Launch code | `003-00005-003` |
| 4 | Coordinates | `40.8214,14.4262` |
| 4 | Verification | `-9223372036854771923` |

## Comment on trouve

PE32+ console MSVC C++ non optimise (teste sous Wine, entrees envoyees apres chaque prompt / `pause`).

- **Jour 1** (`0x140002360`) : 8 chiffres, `v = rol32((0x29a + Σascii - 0x29a) ^ 0x29a, 4) * (len-3)`. Le test (`0x140003ee0`)
  compare a `((c²+11²)*2026 - 120739968)/2 - (c+0x49)` avec `c = 2*122 = 244` → `62240` → `Σascii = 400`.
- **Jour 2** (`0x140002490`) : la chaine globale `Dlyyov#Dsvvoh#Fmornrgvw` passee en **atbash** (`z-c+a`, non-lettres → `-`).
- **Jour 3** (`0x140002640`) : nom <= 8 caracteres, code = concatenation de `fib(tolower(c)-'a')` (fonction recursive `0x140002600`).
- **Jour 4** (`0x1400036a0`) :
  - launch code (`0x1400032c0`) : 13 caracteres `XXX-XXXXX-XXX`, somme ASCII de chaque bloc divisible par 7 ;
  - coordonnees (`0x140003050`) : format `dd.dddd,dd.dddd` ; chaque partie doit egaler `f(nom, launch, i)` (`0x140002820`),
    un gros calcul xorshift/flottant… qui se termine par `a8 + (a0 - a0) + (x - x) …` : il vaut donc la constante `40.8214` / `14.4262` ;
  - verification (`0x1400034a0`) : `x = bits(lat+lon) ^ bits(666.0)` + `(int32)fnv1a64(launch) * len(nom)` (non signe),
    `x *= 100` tant que `< 1e9`, `round`, `^ len(nom)*0x309`, compare a `stoll(saisie)`.
