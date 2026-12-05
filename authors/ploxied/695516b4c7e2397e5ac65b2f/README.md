# Ploxied's Last of 25

| | |
|---|---|
| **ID** | [`695516b4c7e2397e5ac65b2f`](https://crackmes.one/crackme/695516b4c7e2397e5ac65b2f) |
| **Auteur (site)** | Ploxied |
| **Auteur (local)** | ploxied |
| **SHA-256** | `0b366cb383920afd09d2ddf3afe8b83306d08d0d3735e335b696703a5a5fd3e8` |

## Origine

- Page : https://crackmes.one/crackme/695516b4c7e2397e5ac65b2f
- Download : https://crackmes.one/download/crackme/695516b4c7e2397e5ac65b2f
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

Mot de passe : `FBMQBTTOPUUIFS` (n'importe quel nom d'utilisateur, ex. `petik`)

```
$ printf 'petik\nFBMQBTTOPUUIFS\n' | wine original/crackme.exe
Enter username:Enter password:
[*] Access granted. Goodbye 2025!
```

## Write-up

PE32+ MinGW C++. Les messages sont XORés (clé 0xAA) et déchiffrés à la volée. `main` (`0x1400c5500`) commence par un anti-debug (PEB `BeingDebugged` / `NtGlobalFlag`) et un checksum des 0x200 premiers octets d'un module.

- Le **nom d'utilisateur** est lu puis transformé (`(2c) ^ 0x27`, puis inversé), mais le résultat n'est jamais utilisé : c'est un leurre.
- Le **mot de passe** `p` subit :
  1. `p[i] = (p[i] ^ 0x20) - 1`
  2. `p = p[n/2:] + p[:n/2]` (échange des deux moitiés)
  3. `len(p) == 14` et `memcmp(p, "nottherealpass", 14) == 0`

La chaîne « nottherealpass » qu'on voit en clair est donc bien la cible, mais après transformation. Pour inverser : on ré-échange les moitiés (`ealpassnotther`), puis `c = (t + 1) ^ 0x20`, ce qui donne `FBMQBTTOPUUIFS`.

Solveur : [`tools/last25-solve.py`](tools/last25-solve.py).
