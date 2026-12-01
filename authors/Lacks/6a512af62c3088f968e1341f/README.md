# Lacks's Level 8

| | |
|---|---|
| **ID** | [`6a512af62c3088f968e1341f`](https://crackmes.one/crackme/6a512af62c3088f968e1341f) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Lacks |
| **Plateforme** | Windows PE64 console (MSVC, `crackmetest.pdb`) |
| **SHA-256** | `47606916018b3c1d72bf6382db6d233e1c56031010d36c3d87b18934bf50cb5d` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/level8.exe` | binaire d'origine (non modifié) |
| `tools/level8-solve.py` | solveur (émule le bytecode de la mini-VM) |

## Réponse

**Mot de passe : `matrix`** (pas de username).

```bash
python3 tools/level8-solve.py            # password = matrix | flag = Yu`f}l5
python3 tools/level8-solve.py -q         # matrix
python3 tools/level8-solve.py --check original/level8.exe   # lance wine avec le mot de passe
```

## Premier regard

`file` : PE32+ console x86-64. `strings` : `Enter 6-Letter Password:`, `[+] Correct! Decrypted flag:`, `[-] Access Denied. Decrypted output: … (Garbage!)`. Pas de packer, ~21 Ko.

## Flow

1. Deux initialiseurs statiques (`0x140001000`, `0x140001070`) remplissent deux `std::vector<uint8_t>` globaux :
   - `0x140006218` : 7 octets `33 1f 0a 0c 17 06 5f` (flag chiffré) ;
   - `0x140006230` : 54 octets de bytecode.
2. `main` (`0x1400013b0` environ) lit le mot de passe (`getline`), calcule `k = ~(somme des octets signés)` (octet bas), puis **déchiffre toujours** les 7 octets par `XOR k` ; le résultat est affiché dans les deux cas.
3. Si `len == 6`, le bytecode est exécuté ; un seul flag `ok` (`r11b`) décide entre « Correct » et « Access Denied ».

## Comment on trouve

Ancrage : `objdump -d -M intel level8.exe` (pas d'IDA dans cet environnement) ; les `mov DWORD PTR [rbp-0x40..], imm32` de `0x140001070` sont le bytecode, ceux de `0x140001004` le flag chiffré.

La VM (`0x1400015b0`), triplets `(op, arg, pad)` :

```asm
movzx r8d,[rdx+r10+1]     ; arg
movzx eax,[rdx+r10]       ; op
sub eax,1 ; je  L1        ; op 1 : if arg<6: acc = pw[arg]      (r9b)
sub eax,1 ; je  L2        ; op 2 : acc ^= arg
cmp eax,1 ; je  L3        ; op 3 : ok &= (acc == arg)           (r11b)
xor r11b,r11b             ; autre op : ok = 0
add rdx,3
```

Décodage des immediates little-endian (`0x02000001` → `01 00 00 02`, …) → 18 triplets :

```
01 00 | 02 12 | 03 7f     -> pw[0] ^ 0x12 == 0x7f -> 0x6d 'm'
01 01 | 02 34 | 03 55     -> 0x61 'a'
01 02 | 02 56 | 03 22     -> 0x74 't'
01 03 | 02 78 | 03 0a     -> 0x72 'r'
01 04 | 02 90 | 03 f9     -> 0x69 'i'
01 05 | 02 bc | 03 c4     -> 0x78 'x'
```

Chaque caractère = `arg_cmp ^ arg_xor`, d'où `matrix`.

Piège : le « flag déchiffré » dépend de la somme du mot de passe (`k = ~0x295 & 0xff = 0x6a`) et sort `Yu`f}l5`. En bruteforçant `k`, `0x7e` donnerait `Matrix!`, mais ce k ne correspond à aucun mot de passe accepté par la VM : l'affichage reste du bruit, l'acceptation seule compte.

## Vérification (Wine, `xvfb-run -a wine64 original/level8.exe`)

| Entrée | Sortie |
|---|---|
| `matrix` | `[+] Correct! Decrypted flag: Yu`f}l5` |
| `xxxxxx` | `[-] Access Denied. Decrypted output: 0%#8)p (Garbage!)` |

## Notes

- Debug GDB / x64dbg : non utilisés (reverse statique + preuve Wine).
- Avec les valeurs du dépôt, aucun username : l'exemple `petik` ne s'applique pas.
