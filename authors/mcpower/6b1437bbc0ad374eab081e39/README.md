# mcpower's Form3

| | |
|---|---|
| **ID** | [`6b1437bbc0ad374eab081e39`](https://crackmes.one/crackme/6b1437bbc0ad374eab081e39) |
| **Auteur (site)** | mcpower |
| **Auteur (local)** | mcpower |
| **SHA-256** | `dd8a0120934b818c0e4d4c3f6005e48f70e9f0838fa202845e3291bb3f6c6e78` |

## Origine

- Page : https://crackmes.one/crackme/6b1437bbc0ad374eab081e39
- Download : https://crackmes.one/download/crackme/6b1437bbc0ad374eab081e39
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

Keygen. Exemple : nom `petik` → serial `5U9Y0`

```
$ python3 tools/form3-keygen.py petik
5U9Y0
$ python3 tools/form3-verify-unicorn.py      # exécute la vraie routine du binaire sous Unicorn
petik 5U9Y0 True
...
```
Message de succès (table 0x401e31, XOR 0x5A) : « Gutes Cracken :) » ; échec : « Zugriff verweigert ! ».

## Write-up

PE32 GUI FASM de 8 Ko. Les imports sont résolus à la main (parcours du PEB, export table, `LdrGetProcedureAddress`). La routine de vérification (`0x402cab`, 0x67 octets) est chiffrée par XOR 0xC3 et déchiffrée au démarrage, avant `FlushInstructionCache`. Une fois déchiffrée :

```
GetWindowTextA(name) ; GetWindowTextA(serial)
gen(name, "PASSWORD", buf)      ; 0x402567
return lstrcmpA(serial, buf) != 0
```

`gen` met le nom et la clé en majuscules et transforme chaque caractère alphanumérique `c` :
`val(A..Z)=1..26`, `val(0..9)=27..36`, `s = val(c) + val(key[j])`, `s -= 36` si `s > 36`, puis on prend `"ABC…Z0…9"[s-1]`. Les autres caractères sont recopiés tels quels.

Piège : l'auteur charge le caractère de clé avec `mov ch, [ecx+…]`, ce qui écrase l'octet haut du compteur ECX. Après chaque caractère alphanumérique, `ecx > len(key)` et l'index retombe à 1. En pratique, la clé est presque toujours `'P'` ; elle n'avance qu'après un caractère non alphanumérique. Le keygen reproduit ce comportement, et il est vérifié en émulant la routine d'origine sous Unicorn.

Outils : [`tools/form3-keygen.py`](tools/form3-keygen.py), [`tools/form3-verify-unicorn.py`](tools/form3-verify-unicorn.py).
