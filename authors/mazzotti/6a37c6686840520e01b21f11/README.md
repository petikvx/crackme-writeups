# Mazzotti's Spaghetti Keygen

| | |
|---|---|
| **ID** | [`6a37c6686840520e01b21f11`](https://crackmes.one/crackme/6a37c6686840520e01b21f11) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Mazzotti |
| **Plateforme** | Linux x86-64, ELF PIE C++ (libstdc++), sans section headers |
| **SHA-256** | `c2e781f3a1839bcaf24908850317774790da82b0ae4576bb228e59b943c598b4` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/test_test` | binaire d'origine (non exécutable, non modifié) |
| `tools/spaghetti-solve.py` | solveur + `--check` (copie le binaire en tmp et l'exécute) |
| `tools/predicates-trace.py` | harnais ptrace : pose des breakpoints après chacun des 16 prédicats de `main` et affiche leur retour |

## Réponse

Pas de username : le mot de passe est une suite de **`P`** (longueur 8 à 123).

```text
PPPPPPPP
```

```bash
python3 -I tools/spaghetti-solve.py --check     # affiche PPPPPPPP, vérifie sur le binaire
```

## Premier regard

- `file` : ELF 64 PIE, *no section header* → `objdump -d` classique ne marche pas ; j'ai désassemblé l'image brute :
  `objdump -D -b binary -mi386:x86-64 -M intel --start-address=0x2000 --stop-address=0x4921 original/test_test`
  (segment R E `0x2000-0x4921`, entry `0x22e0`, `main` = `0x37cd`).
- Strings : `You thought i am that dumb?` (0x500a), `Skill issue! ;$` (0x5026), `Level-up :3` (0x5036).
- `original/test_test` n'a pas le bit exécutable : le copier ailleurs (`chmod +x`) pour l'essayer.
- Pas de `decc`/IDA/gdb disponibles sur cette machine : lecture asm + harnais ptrace maison.

## Flow de `main` (0x37cd)

1. `cin >> s` (un seul mot, pas d'espace).
2. Si `len(s) <= 7` ou `len(s) > 0x7b` → « You thought i am that dumb? ».
3. Appelle **16 prédicats** `bool f(string)` (0x23c9, 0x2505, 0x2655, 0x280a, 0x29e7, 0x2a6b, 0x2ae2, 0x2c68, 0x2dab, 0x2f51, 0x3101, 0x2f92, 0x32f9, 0x3451, 0x3464, 0x3686) et additionne les retours dans `[rbp-0x64]`.
4. Pour 6 d'entre eux, un `exit` immédiat « Skill issue » s'ils sont faux.
5. `cmp [rbp-0x64], 0x10` : il faut **16/16** → « Level-up :3 ».

## Comment on trouve

Le « spaghetti » (boucles de 100000 itérations, `std::distance` inutiles, `div` par `len`…) est du bruit : la plupart des prédicats retournent 1 quel que soit le contenu. Exemples lus en asm :

- `0x23c9`/`0x2655` : boucles `+/-` sur `s[i % len] > 3`, puis `s.empty()` ; chaîne non vide → 1.
- `0x2a6b`, `0x2f51`, `0x2c68` : les deux branches du `if` finissent sur `mov eax,1` (ou compteur `+1` 0x84cf fois, jamais 0).
- `0x29e7` : somme de booléens, `js` jamais pris.

Pour ne pas tout lire, `tools/predicates-trace.py` lance le binaire sous ptrace (ASLR désactivé par la lecture de `/proc/pid/maps` pour la base), pose un `int3` à chaque adresse de retour (`0x389a`, `0x38cb`, …, `0x3b79`) et lit `al`. Résultat sur `petikpetik` et `abcdefgh` : tout à 1 **sauf le 12ᵉ appel, `0x2f92`** (retour en `0x3ab5`).

`0x2f92` (extraits) : pour chaque caractère `c` de la chaîne

```asm
3032: movsx rdx, c          ; c
304c: eax = c ^ (c+2)       ; xor
305f: imul eax, eax, 0x4d2  ; *1234
      ... % 0x8d (141)      ; réduction par multiplication magique 0x3a196b1f
30a0: cmp ebx, eax          ; == valeur fournie par le conteneur interne (0x41ce → 0x439e)
      je  suite             ; sinon return 0
```

Le conteneur est construit par `0x4176(…, 0x3c, 0x8c)` et interrogé avec `c` ; plutôt que de rétro-ingénierer l'implémentation (table de hachage maison, mod 0x137), je l'ai balayé empiriquement : une chaîne `c×8` pour chaque octet 1..255 (hors blancs) et lecture de `al` en `0x3ab5`. Seul **`P` (0x50)** donne un 1 (et l'octet 0x9f, inutile : il casse d'autres tests et n'est pas imprimable). Vérif à la main pour `P` : `0x50 ^ 0x52 = 2`, `2*1234 = 2468`, `2468 mod 141 = 71`, valeur attendue par le conteneur.

Donc : tous les caractères doivent être `P`, longueur ∈ [8, 123] (garde de `main`). `petik` n'est pas pertinent ici : pas de champ user.

## Vérification

```text
$ python3 -I tools/spaghetti-solve.py --check
[PPPPPPPP] -> 'Level-up :3'
[petikpetik] -> 'Skill issue! ;$'
```

Autres cas (binaire copié et exécuté) : `PPPPPPP` (7) → « You thought i am that dumb? » ; `P`×9 et `P`×123 → `Level-up :3` ; `P`×>123 → « You thought… » ; `abcdefgh` → « Skill issue! ;$ ».

## Notes

- Pas de GDB utilisé (absent) : trace via ptrace Python (`tools/predicates-trace.py`, à lancer sur une copie exécutable du binaire).
- Toute la logique « difficile » est du leurre ; seul le prédicat `0x2f92` filtre l'alphabet.
