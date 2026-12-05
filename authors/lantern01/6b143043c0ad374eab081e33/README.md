# lantern01's yuri v2

| | |
|---|---|
| **ID** | [`6b143043c0ad374eab081e33`](https://crackmes.one/crackme/6b143043c0ad374eab081e33) |
| **Auteur (site)** | lantern01 |
| **Auteur (local)** | lantern01 |
| **SHA-256** | `23b25a3e926aedd9e2bbfed2077a47bd7ea55df5d700824d07e24267ff39ec87` |

## Origine

- Page : https://crackmes.one/crackme/6b143043c0ad374eab081e33
- Download : https://crackmes.one/download/crackme/6b143043c0ad374eab081e33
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

Mot de passe : `LTIwNDY3NzYyMDM=` (unique sur tout l'espace int32).

```
$ echo 'LTIwNDY3NzYyMDM=' | wine original/owncm2.exe
Enter the password: colli``(((=kloj...   # branche succès (message XOR 0x35 de l'auteur, mal encodé)
```
(un mauvais mot de passe affiche `Wrong!!`)

## Write-up

PE32+ MinGW C++ non strippé. `main` → `anti_check()` (IsDebuggerPresent & co), lit un mot avec `cin`, appelle `hash_fun(input)` : succès si le résultat vaut 0. Les chaînes sont XORées (prompt ^0x55, succès ^0x35, `Wrong!!` ^0x60).

`hash_fun(s)` = `hash(VM_fun(s), s)` :

- `VM_fun` exécute 4 « opcodes » par caractère `c` (signé), accumulateurs 32 bits :
  1. `a += c + 0x3280a4f6`
  2. `b += c ^ a`
  3. `d += c | b`
  4. `r = (d - 0x740de4b4) ^ 0x5af8`
  et renvoie `r` (int).
- `hash(v, s)` renvoie `base64(to_string(v)) != s`.

Il faut donc un point fixe `s == base64(to_string(VM_fun(s)))`. Le mot de passe est forcément le base64 d'un entier décimal : on énumère les 2³² entiers `n`, on calcule `s = base64(str(n))` et on teste `VM_fun(s) == n` (~30 s sur 8 cœurs avec OpenMP). Une seule solution : `n = -2046776203` → `LTIwNDY3NzYyMDM=`.

Solveur : [`tools/yuri-solve.c`](tools/yuri-solve.c).

