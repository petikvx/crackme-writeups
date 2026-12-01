# AdminX's NeuroVault

| | |
|---|---|
| **ID** | [`6a0368f48fab7bbca2730160`](https://crackmes.one/crackme/6a0368f48fab7bbca2730160) · [`ORIGIN.yml`](ORIGIN.yml) |
| **Auteur** | AdminX |
| **Plateforme** | Windows x86-64, PE32+ console (MinGW-w64), ZIP `nv.zip` (mot de passe `crackmes.one`) |
| **SHA-256 du ZIP** | `55b066d9d5618b680e351a9ebf58f677308b17985037650f735a7d19ff66b28f` |
| **SHA-256 `neurovault.exe`** | `f28f51666cbc4b514566d7481e72eb92c5edbbe2c711e33d362ba9ccd15bf168` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/nv.zip` | archive d’origine (non modifiée) |
| `analysis/extract/nv/` | contenu extrait du ZIP (`neurovault.exe`, `README_FOR_CRACKERS.md`) |
| `analysis/neurovault.objdump.asm` | `objdump -d -M intel` complet |
| `analysis/bytecode.bin` | bytecode de la VM (45 octets) |
| `tools/neurovault-solve.py` | solveur (`-q`, `--check`, `--wine`) |

## Réponse

```text
NV-4E563031-VAULT
```

(pas de nom d’utilisateur : un seul serial, insensible à la casse — l’entrée est passée en majuscules.)

```bash
python3 tools/neurovault-solve.py -q            # NV-4E563031-VAULT
python3 tools/neurovault-solve.py --check --wine
```

## Premier regard

```bash
unzip -P crackmes.one original/nv.zip -d analysis/extract
file analysis/extract/nv/neurovault.exe   # PE32+ console x86-64 (MinGW-w64), strippé
strings -n 5 neurovault.exe               # aucune chaîne lisible : messages obfusqués
```

- Imports parlants : `IsDebuggerPresent`, `CheckRemoteDebuggerPresent`, `GetProcAddress` (→ `NtQueryInformationProcess`), `VirtualProtect`, `GetProcessTimes`, `fgets`/`fputs`, `strcmp`.
- `README_FOR_CRACKERS.md` : « Find a serial that triggers the **real** success output » → il existe un faux succès.
- Les messages affichés sont des chaînes pseudo-chiffrées (le texte à l’écran est du charabia, même pour le cas « bon ») : on ne peut pas se fier au texte, seulement à *quelle* chaîne sort.

## Flow

`main` (`0x140004160`, appelé depuis le CRT en `0x1400010d4`) :

1. déchiffre en mémoire un petit bloc (45 octets, `xor` avec `-0x20+7*i` puis `^0xcc`), calcule un CRC32 sur `0x1400014a0` (0x40 octets) avant/après `VirtualProtect` (anti-patch), mesure un `rdtsc` (anti-lenteur) ;
2. appelle `0x140001530` (anti-debug) ; si vrai → message d’erreur + `ExitProcess` ;
3. parcourt une table de 4 callbacks en `0x140006060` : `0x1a20` (bannière), `0x1db0` (`fgets` + passage en majuscules), `0x2010` (**validateur leurre**), `0x2290` → `0x22a0` (**validateur réel**). Chacun reçoit un drapeau « déjà fini » ; le premier qui réussit le positionne.

## Comment on trouve

### Ancrage

```bash
objdump -d -M intel neurovault.exe > analysis/neurovault.objdump.asm
```
Pas de `main` symbolique : on part des imports (`fgets` @IAT `0x14000a458`, `strcmp`, `strlen`) puis de la table de 4 pointeurs en `.rdata` `0x140006060` (`0x1a20, 0x1db0, 0x2010, 0x2290`). (IDA/`decc` n’étaient pas disponibles sur la machine : lecture à l’objdump + Python/pefile.)

### Validateur leurre — `0x140002010`

```asm
cmp rax,0x11            ; len == 17
cmp [rsi],'N' / [rsi+1],'V' / [rsi+2],'-' / [rsi+0xb],'-'
strcmp(rsi+0xc, "VAULT")      ; "VAULT" @0x140006024
; 8 caractères [3..10] hex (0-9A-F), on somme leurs valeurs → ecx
imul eax,ecx,0xfefefeff ; add eax,0x37373737 ; cmp eax,0x1010100 ; ja fail
```
`ecx * -0x01010101 + 0x37373737 <= 0x01010100` ⇔ `ecx == 0x37` : la **somme des 8 digits hex vaut 55**. Exemple `NV-77777776-VAULT` passe. Il affiche un message de succès… mais c’est le *fake* (chaîne `0x62c0…`), la sortie se termine sur la même signature que le vrai, d’où le piège.

### Validateur réel — `0x1400022a0`

Même format (`len==17`, `NV-`, `-` en `+0xb`, `VAULT`), les 8 hex sont convertis en **4 octets** `in[0..3]` (par paires de nibbles, SSE `punpcklb`/`pminub`…), puis un **interpréteur de bytecode à pile** est exécuté (`0x140002400`, `jmp` via table à `0x14000602c`, 13 entrées). Succès si la pile finit à `1` (`cmp BYTE PTR [rsp+rdx+0x50],1` en `0x140002644`).

Handlers (opcode → rôle, lus dans le désassemblage) :

| op | handler | rôle |
|---|---|---|
| 1 | `0x2950` | push imm8 |
| 5 | `0x29f8` | push `in[n]` (n ≤ 3) |
| 2 / 3 / 7 / 9 | `0x2910 / 0x28d0 / 0x29c0 / 0x2858` | add / xor / and / mul (8 bits) |
| 4 | `0x2890` | rol(second, top) |
| 11 | `0x2a48` | sub (second − top) |
| 6 | `0x2978` | eq |
| 12 | `0x2830` | dup |
| 8 | — | fin |

Bytecode (45 octets, forme finale = `rdata[0x6220..]^rdata[0x6300..]` puis `rdata[0x6100..]`), désassemblé par le solveur :

```text
in0+in1 == 0xa4        ; 05 00 05 01 02 01 a4 06
in2^in3 == 0x01        ; 05 02 05 03 03 01 01 06   AND
rol(in0,4) == 0xe4     ; 05 00 01 04 04 01 e4 06   AND
in1*in2 == 0x20 (mod 256) ; 05 01 05 02 09 01 20 06 AND
in3-in0 == 0xe3        ; 05 03 05 00 0b 01 e3 06   AND  ; 08
```

### Résolution

1. `rol(in0,4)=0xe4` ⇒ `in0 = ror(0xe4,4) = 0x4e` (`N`).
2. `in1 = 0xa4 − 0x4e = 0x56` (`V`).
3. `in3 = 0xe3 + 0x4e = 0x31` (`1`).
4. `in2 = in3 ^ 1 = 0x30` (`0`) ; contrôle : `0x56 * 0x30 = 0x1020 ≡ 0x20 (mod 256)` ✔.

Octets `4E 56 30 31` (`"NV01"`) ⇒ hex `4E563031` ⇒ **`NV-4E563031-VAULT`**. Solution unique (le solveur énumère et vérifie en ré-exécutant la VM). Somme des digits = 36 ≠ 55 : le leurre n’est donc **pas** déclenché, c’est bien le chemin réel.

### Pièges

- Le texte affiché est déjà illisible (obfusqué) : on distingue les cas par la **longueur / le contenu** des sorties, pas par le sens.
- Le leurre `somme == 55` donne un « succès » qui n’est pas le vrai.
- Anti-debug `0x140001530` : `IsDebuggerPresent`, `CheckRemoteDebuggerPresent`, `NtQueryInformationProcess` (classes 7 et `0x1e`), `PEB->ProcessHeap` flags (`+0x74/+0x78`), `CloseHandle(0xdeadbeef)` : **sous Wine il déclenche** et le binaire n’affiche que le message d’erreur puis quitte.

## Vérification

Sous Wine l’original s’arrête sur l’anti-debug (sortie identique pour tout serial : `DdpfGzHoDd…`). Pour prouver la logique, on utilise une **copie** (jamais `original/`) où `0x140001530` (offset fichier `0x930`) est remplacée par `xor eax,eax ; ret` — 3 octets, le reste (validateurs, CRC de `0x14a0..0x14e0`) est intact :

```bash
python3 tools/neurovault-solve.py --check --wine
```

| Entrée | Sortie (fin) | Longueur |
|---|---|---|
| `NV-4E563031-VAULT` | `…\x7fPEofzes}ead\x7fzNdfso@}fvb{P` (message de succès **réel**, distinct du leurre) | 161 |
| `NV-77777776-VAULT` (leurre) | `…zAeed#Gs}bbd\x7ft#hdveohdzbo#tadz@}fvb{P` (faux succès) | — |
| `NV-00000000-VAULT` / `…-VAULTX` (KO) | `…zIbw}vt\x7fz###zbdsj}vP` (échec) | 114 |
| `nv-4e563031-vault` | idem OK (mise en majuscules) | 161 |

Le message de succès n’est lisible ni en clair ni après `xor 0x5a` simple (obfuscation propre à l’auteur, non décodée) : la preuve repose sur la différence de sortie entre les trois chemins (réel / leurre / échec), cohérente avec la lecture statique.

> Limite honnête : preuve exécutée sur la copie à anti-debug neutralisé ; l’exécutable d’origine seul, sous Wine, est bloqué par l’anti-debug. Sur Windows natif sans débogueur, `NV-4E563031-VAULT` est le serial attendu.

## Notes

- Pas d’utilisateur / login : pas de keygen, un unique serial.
- Ce n’est **pas** la somme de digits (leurre) ; le serial réel encode simplement `"NV01"`.
- Aucun patch sur `original/` ; la copie patchée n’est pas conservée dans le dépôt (le solveur la recrée dans un dossier temporaire).
