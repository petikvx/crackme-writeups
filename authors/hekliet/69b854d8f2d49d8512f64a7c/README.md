# hekliet's hekliet keygenme #1

| | |
|---|---|
| **ID** | [`69b854d8f2d49d8512f64a7c`](https://crackmes.one/crackme/69b854d8f2d49d8512f64a7c) |
| **Auteur** | hekliet |
| **SHA-256 (ZIP)** | `64d0f5395d97db9347aa0b132f179f607ac02d36f6907f20ba61732ccd19d8ed` |
| **Contenu ZIP** | `keygenme_linux` (ELF64 PIE, C/GCC, non strippé) + `keygenme_windows.exe` (PE64) |

## Solution : keygen

`python3 tools/keygen.py <name>` → clé `"<hex64> <hex64>"` (2 × `%16lx`).
Exemple : `etienne` → `c0154332ca7276e6 3fee19965393b72a`.

## Analyse (ELF `keygenme_linux`)

- `main` : nom (`%95[^\n]`), puis deux `unsigned long` hex lus **directement comme des `double`** `r1`, `r2`.
- `do_something_with_the_name` : `c1` = XOR des octets `[0, n/2)`, `c2` = XOR des octets `[n/2, n)`.
  `a = 5·(2·c1/128 − 1)`, `b = 5·(2·c2/128 − 1)` ; si `|b|<0.1` → `b=1.0` ; si `a²−4b ≤ 0` → `b = −|b|` (garantit des racines réelles).
- `is_key_valid` : pour `t = −1.0 … 1.0` pas 0.1 (`t≠0`), vérifie
  `|r1²e^{r1t} + r2²e^{r2t} + a(r1e^{r1t}+r2e^{r2t}) + b(e^{r1t}+e^{r2t})| < ~1.2e-10`,
  c.-à-d. `y=e^{rt}` solution de `y'' + a·y' + b·y = 0` ⇒ `r1`, `r2` sont les racines de `x² + a·x + b = 0`.
- Keygen : racines (formule stable) → bits IEEE-754 en hex.

## Vérification

Keygen testé contre le binaire ELF original (extrait du ZIP) : noms fixes + 60 noms aléatoires, tous « Key is valid. ». Le PE Windows n'a pas été exécuté (même source supposée).

## Status

- [x] reverse
- [x] write-up
- [x] solveur
