# meteor_dev's keygen #1

| | |
|---|---|
| **ID** | [`6b11a68b2c7537120cbe8f99`](https://crackmes.one/crackme/6b11a68b2c7537120cbe8f99) |
| **Auteur** | meteor_dev |
| **Plateforme** | Windows PE64, console, C++ (MSVC, Release) |
| **Difficulté (site)** | 2.0 |
| **SHA-256** | `46014ffe81d5dda12b8934acbb0ffb7317a727b358e630a91072563813a844ce` |

Voir [`ORIGIN.yml`](ORIGIN.yml).

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/Crackme.exe` | binaire d'origine (non patché) |
| `tools/meteor-keygen1-solve.py` | keygen / vérification sous Wine |

## Réponse

Le serial est un entier 32 bits, fonction du username :

```
serial = (0x539 + Σ_{i=0}^{n-1} (user[i] ^ 0x2a) · (i + 1))  mod 2^32
```

| Username | Serial |
|---|---|
| `petik` | `2460` |

```bash
./tools/meteor-keygen1-solve.py --user petik -q     # 2460
./tools/meteor-keygen1-solve.py --check original/Crackme.exe   # Wine : correct, good job bro!
```

## Premier regard

```bash
file original/Crackme.exe      # PE32+ console x86-64
strings -n 6 original/Crackme.exe
```

Strings visibles : bannière ASCII « Meteor Dev », `hello, this is my first crackme`, `username: `, `serial Key: `, `Debugger detected! clossing :3`. En revanche **ni** `correct…` **ni** `bad key…` en clair : les messages de résultat sont chiffrés.

## Flow

`main` en `0x140001290` (repéré via les `lea` vers `0x1400043c8` / `0x140004400`, les chaînes de debugger et de bannière) :

1. **Anti-debug** : lecture de `PEB.BeingDebugged` (`gs:[0x60] + 2`) ; si ≠ 0 → affiche `Debugger detected!` puis `pause`. Rien à contourner hors débogueur.
2. Construit deux `std::string` à partir d'immédiats 32 bits (les chaînes de succès / échec, voir ci-dessous).
3. Affiche la bannière, lit `username` avec `std::cin >> std::string` (`0x140001a30`), puis le serial avec `cin >> unsigned/int` dans un DWORD (`[rbp-0x3d]`).
4. Calcule le serial attendu (boucle ci-dessous), le compare au DWORD saisi.
5. Affiche le message décodé (XOR `0x55`) correspondant.

## Comment on trouve

### Messages chiffrés

Dans `main`, avant la saisie, on voit des `mov DWORD PTR [rbp-0x79], 0x27273a36`, `0x79213630`, … (22 octets) puis `0x75313437`, `0x792c303e`, … (17 octets). Ces chaînes sont recopiées dans des `std::string`. Plus loin, deux boucles (`0x1400014d0` et `0x140001580`) font `movzx r9d, byte [..]; xor r9b, 0x55` avant l'affichage → clé XOR `0x55`.

Décodage des immédiats (little-endian) :

```
36 3a 27 27 30 36 21 79 ...  ^ 0x55  ->  "correct, good job bro!"   (branche OK  : flag 1 à [rbp-0x41])
37 34 31 75 3e 30 2c 79 ...  ^ 0x55  ->  "bad key, nice try"        (branche KO  : flag 2)
```

Cela confirme la branche de succès : `jne 0x14000154d` en `0x14000149f` saute vers le message d'échec ; le fall-through (`0x1400014a5`) affiche `correct, good job bro!`.

### Le prédicat

```asm
140001450  mov  r8d, 0x539              ; acc = 1337
14000147c  movzx ecx, byte [rax+rdx]    ; user[i]
140001480  xor  ecx, 0x2a               ; ^ 0x2a
140001483  lea  eax, [rdx+1]            ; i + 1
140001486  imul ecx, eax                ; * (i+1)
140001489  add  r8d, ecx                ; acc += ...
14000148c  inc  rdx ; cmp rdx, r9 ; jb  ; boucle sur la longueur du username
14000149b  cmp  [rbp-0x3d], r8d         ; serial saisi == acc ?
14000149f  jne  bad
```

Soit `acc = 0x539 + Σ (user[i] ^ 0x2a)·(i+1)` en arithmétique 32 bits.

### Exemple `petik`

| i | char | `c ^ 0x2a` | × (i+1) |
|---|---|---|---|
| 0 | `p` (0x70) | 0x5a = 90 | 90 |
| 1 | `e` (0x65) | 0x4f = 79 | 158 |
| 2 | `t` (0x74) | 0x5e = 94 | 282 |
| 3 | `i` (0x69) | 0x43 = 67 | 268 |
| 4 | `k` (0x6b) | 0x41 = 65 | 325 |

Somme = 1123 ; `1123 + 1337 = 2460`.

## Vérification

Sous Wine (`xvfb-run -a /usr/lib/wine/wine64 original/Crackme.exe`) :

```
username: petik
serial Key: 2460   -> correct, good job bro!
serial Key: 2461   -> bad key, nice try
```

Le solveur `--check` rejoue le cas OK automatiquement.

## Notes

- Le « serial » est un entier saisi par `cin >>` : si le résultat dépasse la plage de l'extraction (usernames très longs), `cin` sature ; pour les usernames courts comme `petik` aucun souci.
- La seule protection est le test `BeingDebugged` ; pas de packer, pas d'obfuscation hormis le XOR `0x55` des messages.
- Pas de GDB ni de débogueur utilisé (le binaire détecte le débogueur) : analyse statique `objdump -d -M intel` + vérification Wine.
