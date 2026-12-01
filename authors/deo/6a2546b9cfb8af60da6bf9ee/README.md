# deo's Low cortisol crack me

| | |
|---|---|
| **ID** | [`6a2546b9cfb8af60da6bf9ee`](https://crackmes.one/crackme/6a2546b9cfb8af60da6bf9ee) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | deo |
| **Plateforme** | Windows PE64 console (MSVC, C++ iostream), 16 896 octets |
| **SHA-256** | `11eddafe4da31d0420c9f4ce1f93291beab498fe12bd16c1a4fe7d149456baba` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/crackme5.exe` | binaire d'origine (intact) |
| `tools/deo-cortisol-solve.py` | solveur : déchiffre le stage, décode la VM, inverse le prédicat (`-q`, `--check`) |
| `tools/deo-cortisol-harness.c` | harnais Linux : charge le blob `.data` de l'exe et l'appelle (preuve sans Wine) |
| `analysis/crackme5.objdump.asm` | désassemblage `objdump` de `.text` |

## Réponse

Prédicat **fixe** (aucune dépendance login → serial ; `petik` est refusé, l'utilisateur attendu est imposé) :

| Champ | Valeur |
|---|---|
| Username | `qP9xLz` |
| PIN | `7184` |
| Serial | `m4X9-88wQ-1cZ5` |

Message de succès : `FLAG{8f2d5e9b_4a1c_7d3f}`.

```bash
python3 -I tools/deo-cortisol-solve.py          # affiche la réponse
python3 -I tools/deo-cortisol-solve.py --check  # + exécution du shellcode extrait (OK / KO)
```

## Premier regard

- `file` : PE32+ console x86-64, 5 sections ; `strings` : `[?] Username: `, `[?] PIN: `, `[?] Serial: `, `========…`. Aucune chaîne de succès/échec en clair.
- Les dernières sections montrent un gros `.data` (0xe00) en RWX-like usage : c'est du code.

## Flow

`main` (`0x140001330`) lit 3 entrées dans une structure de pile : user (`+0x00`, 0x20), PIN (`+0x20`, 8 o), serial (`+0x28`, 0x20), le tout initialisé à 0. Puis :

```asm
140001413  call [VirtualAlloc]        ; r9=0x40 (RWX), taille = dword @0x140005d2c
14000143c  call 0x14000222c           ; memcpy(buf, .data @0x140005000, taille)
140001441  lea  rcx,[rsp+0x20]        ; arg = struct
140001446  call rbx                   ; exécute le blob
...                                    ; cout << (char*)(rsp+0x68)   (sortie écrite par le blob, +0x48)
```

Le programme n'a donc aucun test lui-même : le verdict est un **texte produit par le shellcode** (`+0x48` dans la structure).

## Comment on trouve

1. **Ancrage** : `objdump -d -M intel` → les `lea rdx,[…0x140003300/310/320]` (prompts) puis `VirtualAlloc` + `call rbx`. Le blob = `.data` (offset fichier `0x3000`, VA `0x140005000`).
2. **Stage 1** (désassemblé avec `objdump -D -b binary -mi386:x86-64 --adjust-vma=0x140005000`) : bruit énorme d'instructions inutiles (`xchg r8,r9`, `mov r10,r10`, `nop`) — à filtrer avec `grep -v`. Reste un **RC4** : KSA avec clé de 20 octets `centralCEE_33x000333` (VA `0x14000528a`, `mov r11d,0x14`), puis PRGA XOR sur `0xa8d` octets à partir de `0x14000529e` ; ensuite `jmp` dessus.
3. **Stage 2** (déchiffré en Python, voir `stage2()` dans le solveur) = **mini-VM** : dispatcher `lods al,[rsi]; xor al,0x99; movsxd rdx,[rbx+rax*4]; add rdx,r15; jmp rdx`. Table de 16 handlers en `0x140005926`, bytecode en `0x140005966` (965 octets). Registres VM = 256 qwords sur la pile (`rbp`), numéros `^0xae`, immediates `^0x99…`.

   | op | handler | | op | handler |
   |---|---|---|---|---|
   | 0 | halt | | 8 | `st8 r,off` → `[struct+off+0x48]=r` |
   | 1 | `ld8 r,off` | | 9 | `movi32` |
   | 2 | `xor` | | 10 | `and` |
   | 3 | `addi` | | 11 | `rol r,n` |
   | 4 | `add` | | 12 | `ror r,n` |
   | 5 | `imul` | | 13 | `ld64 r,off` (`[struct+off]`) |
   | 6 | `shr r,n` | | 14 | `or` |
   | 7 | `mov` | | 15 | `movi64` |

4. **Bytecode** (221 instructions, désassemblé par le solveur) :
   - ops 0–3 : `r55=user[0:8]`, `r54=pin[0:8]` (off 32), `r53=serial[0:8]` (off 40), `r52=serial[8:16]` (off 48) ;
   - ops 5–64 : mélange de `xor/add/mul/rol/ror` avec constantes — la moitié sont des **leurres** sur r56–r63 (jamais lus par la suite) ; seules les opérations dont la destination est r52–r55 comptent (elles utilisent aussi r51 comme temporaire, et r55/r54/r53 entre elles) ;
   - ops 65–86 : pour chaque reg live `x` : `r50 = x + C` puis `r48 |= r50` → `r48 == 0` ⇔ les 4 regs valent `-C` (`0xcc34e88cbc1e9a7f`… cf. solveur) ;
   - ops 89–97 : « smear » de `r48` (`|= r48>>32,16,8`) pour que l'octet bas soit non nul dès qu'un bit l'est ;
   - ops 98–219 : écrit 24 octets `(c ^ 0x55) + (r48 & 0xff)` : si `r48==0` → `FLAG{8f2d5e9b_4a1c_7d3f}`, sinon le message est décalé (déchet).
5. **Inversion** : tous les opérateurs sont bijectifs sur 64 bits (`mul` par constante impaire → inverse modulaire). On part des 4 valeurs finales `-C`, on rejoue les ops 65→0 à l'envers (en tenant la valeur courante des autres regs live pour les `xor 53,55` etc.), et on obtient les 4 qwords initiaux :
   `r55 = "qP9xLz\0\0"`, `r54 = "7184\0…"`, `r53 = "m4X9-88w"`, `r52 = "Q-1cZ5\0\0"` → serial = `m4X9-88w` + `Q-1cZ5`.
6. **Pièges** : code fortement bruité (filtrer les `xchg`/`mov r,r`) ; la VM ne contient aucun `cmp` : le verdict passe par l'arithmétique `r48|=…` ; seulement 8 octets du user et 16 du serial sont lus ; ne pas confondre le module stdlib `dis` avec un script local.

## Vérification

Pas de Wine sur la machine de travail : preuve par **exécution native du blob extrait de l'exe d'origine** (même octets que le `memcpy` de `main`), via `tools/deo-cortisol-harness.c` (struct `user@0 / pin@0x20 / serial@0x28`, sortie `@0x48`) :

```text
$ python3 -I tools/deo-cortisol-solve.py --check
Username: qP9xLz
PIN:      7184
Serial:   m4X9-88wQ-1cZ5
OK  : [FLAG{8f2d5e9b_4a1c_7d3f}]
KO  : [EK@Fz7e1c4d8a^3`0b^6c2e|]      # user=petik : message corrompu
```

Un PIN `7185` donne aussi le message corrompu. Le test sous `wine`/Windows réel n'a pas été fait ici (non disponible).

## Notes

- Ce n'est pas un keygen : tout est constant (user, PIN, serial).
- Pas de GDB / x64dbg / IDA utilisés : reverse 100 % statique (`objdump`) + Python.
