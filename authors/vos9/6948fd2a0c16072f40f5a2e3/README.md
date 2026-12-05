# vos9's Crackme EASY

| | |
|---|---|
| **ID** | [`6948fd2a0c16072f40f5a2e3`](https://crackmes.one/crackme/6948fd2a0c16072f40f5a2e3) |
| **Auteur (site)** | vos9 |
| **Auteur (local)** | vos9 |
| **SHA-256** | `5957f33c3bb39c7b1126e8e574e027a49673da194a139fd10234757613db01c6` |

## Origine

- Page : https://crackmes.one/crackme/6948fd2a0c16072f40f5a2e3
- Download : https://crackmes.one/download/crackme/6948fd2a0c16072f40f5a2e3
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

Clé de licence : `AAAA1111BBBB2222`

```
$ printf 'AAAA1111BBBB2222\n\n' | wine original/crackme-v3.exe
  [+] Key accepted!
  ...  FLAG DECRYPTED!   (flag chiffré avec un jeton d'environnement → illisible hors de la machine de l'auteur)
```

## Write-up

PE32+ MinGW, non strippé côté code, avec beaucoup de bruit (anti-debug, « sandbox », 12 checks d'environnement et faux messages `Error 0xDEAD: Skill not found`). La fonction de validation (`0x140002a6b`) :

1. exige 16 caractères, regroupés en 4 dwords little-endian `k[0..3]` ;
2. calcule `out = M · k (mod 2³²)` avec une matrice 4×4 en dur (`0x7a2b1c4d, 0x3e5f6a7b, …`) et compare `out` à `{0x0e15a340, 0x945716da, 0xdb672d8c, 0x1ff40278}` ;
3. vérifie aussi un hash 64 bits de la clé (seed `0xdeadbeefcafebabe`, mélange façon PCG/murmur) contre `0x6b200abe5936eaf4`, et qu'au moins 10 checks d'environnement sont passés.

Le déterminant de `M` est pair, donc pas d'inverse mod 2³² : on résout par relèvement bit à bit (Hensel 2-adique). Il y a 4 solutions mod 2³², et une seule ne contient que des caractères imprimables : `AAAA1111BBBB2222`. Le binaire l'accepte sous Wine.

Solveur : [`tools/crackme-v3-solve.py`](tools/crackme-v3-solve.py).


## Solution

Clé de licence : `AAAA1111BBBB2222`

```
$ printf 'AAAA1111BBBB2222\n\n' | wine original/crackme-v3.exe
  [+] Key accepted!
  ...  FLAG DECRYPTED!   (flag chiffré avec un jeton d'environnement → illisible hors de la machine de l'auteur)
```

## Write-up

PE32+ MinGW, non strippé côté code, avec beaucoup de bruit (anti-debug, « sandbox », 12 checks d'environnement et faux messages `Error 0xDEAD: Skill not found`). La fonction de validation (`0x140002a6b`) :

1. exige 16 caractères, regroupés en 4 dwords little-endian `k[0..3]` ;
2. calcule `out = M · k (mod 2³²)` avec une matrice 4×4 en dur (`0x7a2b1c4d, 0x3e5f6a7b, …`) et compare `out` à `{0x0e15a340, 0x945716da, 0xdb672d8c, 0x1ff40278}` ;
3. vérifie aussi un hash 64 bits de la clé (seed `0xdeadbeefcafebabe`, mélange façon PCG/murmur) contre `0x6b200abe5936eaf4`, et qu'au moins 10 checks d'environnement sont passés.

Le déterminant de `M` est pair, donc pas d'inverse mod 2³² : on résout par relèvement bit à bit (Hensel 2-adique). Il y a 4 solutions mod 2³², et une seule ne contient que des caractères imprimables : `AAAA1111BBBB2222`. Le binaire l'accepte sous Wine.

Solveur : [`tools/crackme-v3-solve.py`](tools/crackme-v3-solve.py).
