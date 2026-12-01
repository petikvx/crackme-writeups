# whekkees's crack me by whekees

| | |
|---|---|
| **ID** | [`69b46e26ddd6176826ae8993`](https://crackmes.one/crackme/69b46e26ddd6176826ae8993) |
| **Auteur** | whekkees |
| **SHA-256** | `cfebda4d9e118a2788cb8aa823c0dc18b5a0774ef10c578d75be8d29de6901ed` |
| **Plateforme** | Windows PE64 console (MSVC) — `crackme5.exe` |

## Solution

Serial : **`SANC-CRAC-KME1`**

## Analyse

Fonction de validation @ `0x1400012a0` :

1. Longueur 14, `-` aux indices 4 et 9, le reste alphanumérique (`isalnum`).
2. `edi` vaut toujours 0 : deux boucles de mixage tournent sur une constante et le résultat (`0x20cc0aa5`) est comparé à `0xdeadbeef` → **jamais égal**. Les « serials » `AAAA-BBBB-CCCC` et `1111-2222-3333` (derrière ce test, @ `0x1400013ea` / `0x14000142c`) sont donc des leurres.
3. Branche réelle (`0x140001514`) : blob `06 14 1b 16 78 16 07 14 16 78 1e 18 10 64` déchiffré par chaîne XOR `0x55` (`out[i] = prev ^ 0x55`, `prev` initial 6, puis octet suivant du blob) → `SANC-CRAC-KME1` ("SANCikovich CRACKME 1", cf. PDB `sancikovich\crackme5`), comparé à l'entrée.
4. (Le test `hash*0x11 ^ 0x1234 == 0x9999` mène à un `return false`, également piégé.)

## Solveur

`python3 tools/crackme5-solve.py` — extrait la blob du binaire original et dérive le serial.

## Vérification

Pas de wine sur la box : vérifié par lecture du désassemblage (objdump) et réimplémentation du prédicat en Python ; non exécuté.

## Status

- [x] reverse
- [x] write-up
- [x] solveur
