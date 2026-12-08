# QPER's LvL 1

| | |
|---|---|
| **ID** | [`6b171e3f4ab951a9999dac3a`](https://crackmes.one/crackme/6b171e3f4ab951a9999dac3a) |
| **Auteur (site)** | QPER |
| **Auteur (local)** | qper |
| **Plateforme** | Linux ELF64 x86-64, C++ (clang 23), non strippé |
| **Difficulté** | 1.0 |
| **SHA-256** | `85076f99d053ffa289a0adfe3799e89b590a91a3353f30779ac434dcdb427289` |

## Origine

- Page : https://crackmes.one/crackme/6b171e3f4ab951a9999dac3a
- ZIP password : `crackmes.one`

Voir [`ORIGIN.yml`](ORIGIN.yml).

## Analyse

`main` affiche `Guess the password`, lit un **entier** via `std::cin >> int`, puis :

```asm
cmp DWORD PTR [rsp+0xc], 0x70d5a3
jne fail            ; "Access denied"
                    ; sinon "Access granted"
```

La fonction `p4ssch3ck()` (`mov eax, 0x70d5a3 ; ret`) a été inlinée : la constante est comparée directement.

## Solution

Mot de passe : **`7394723`** (0x70d5a3).

```console
$ echo 7394723 | ./original/Easy_Crackme
Guess the password: Access granted
```

Solveur : [`tools/solve.py`](tools/solve.py) (`--check` lance le binaire d'origine).

## Status

- [x] reverse
- [x] write-up
- [x] solveur
