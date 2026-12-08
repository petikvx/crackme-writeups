# QPER's LvL 2

| | |
|---|---|
| **ID** | [`6b1740495fa39ab0d4ac29ed`](https://crackmes.one/crackme/6b1740495fa39ab0d4ac29ed) |
| **Auteur (site)** | QPER |
| **Auteur (local)** | qper |
| **Plateforme** | Linux ELF64 x86-64, C++ (GCC 16.2), non strippé |
| **Difficulté** | 2.0 |

## Origine

- Page : https://crackmes.one/crackme/6b1740495fa39ab0d4ac29ed
- ZIP password : `crackmes.one`

Voir [`ORIGIN.yml`](ORIGIN.yml).

## Analyse

`main` lit une ligne (`std::getline`), exige **20 caractères**, puis `check_input` (inliné) vérifie, déroulé 20 fois :

```c
for (i = 0; i < 20; i++)
    if ((input[idx[i]] ^ 0x5a) != exp[i]) fail();   // "Invalid input."
puts("Correct.");
```

- `idx` : 20 qwords à `.rodata+0x30` (permutation `14, 3, 19, 7, 0, 11, …`)
- `exp` : 20 octets à `.rodata+0xd0`

On inverse : `input[idx[i]] = exp[i] ^ 0x5a`.

## Solution

Mot de passe : **`QPER_S3CR3T_P44SWORD`**

```console
$ echo QPER_S3CR3T_P44SWORD | ./original/QPER_LVL2
Input: Correct.
```

Solveur : [`tools/solve.py`](tools/solve.py) (extrait les tables du binaire ; `--check` lance l'original).

## Status

- [x] reverse
- [x] write-up
- [x] solveur
