# LongWiner123's Hard CME

| | |
|---|---|
| **ID** | [`6a1daa532b3df128c1df5d3f`](https://crackmes.one/crackme/6a1daa532b3df128c1df5d3f) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | LongWiner123 |
| **Plateforme** | Windows PE64 console (x86-64) |
| **SHA-256 (7z)** | `19f71953c17aadc490bfd9bd5bf4dfa78104d8b6004399a51144f6b08b6126b3` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/crack.7z` | archive d'origine (mot de passe `crackmes.one`), non modifiée |
| `analysis/extract/crack/crackme.exe` | exe extrait ; `analysis/crackme.exe` = copie de travail ; `analysis/crackme.asm` = `objdump -d -M intel` |
| `tools/longwiner123-solve.py` | keygen + `--check` (Wine) |

## Réponse

| Username | Serial |
|---|---|
| `petik` | **`92D006EB3EF68BB4`** |

```bash
python3 -I tools/longwiner123-solve.py --user petik            # -q pour le serial seul
python3 -I tools/longwiner123-solve.py --user petik --check analysis/crackme.exe
```

## Premier regard

- `file` : PE32+ console x86-64. Banner `CrackMe One`, prompts `Username:` / `Serial  :`, messages `[+]` / `[X]`.
- Les messages d'erreur et de succès sont **obfusqués** (octets `^ 0x5A` recopiés sur la pile), donc invisibles dans `strings`. Le décodage est trivial : `bytes(b ^ 0x5A for b in …)` à partir de `.rdata` `0x140019360`.
- Le README du dépôt de l'auteur indique : « serial dérivé du username de façon déterministe ».

## Flow

1. Lecture du username (`0x1400012xx`), puis du serial (`fgets`-like, `\n` retiré).
2. `0x140001000` : anti-debug (`IsDebuggerPresent`, `CheckRemoteDebuggerPresent`, PEB `BeingDebugged`, test de timing `0x1400010a0`/`0x140001130`). Rien à faire sous Wine sans debugger.
3. Validation du format :
   - username 4..32 car. (`lea ecx,[rdi-4]; cmp ecx,0x1c`), charset testé par un bitmap `bt r8,rcx` : `a-z`, `A-Z`, `0-9`, `-`, `_` ;
   - serial de **16 car. hex** exactement (bitmap `0x7e0000007e03ff` à partir de `'0'` → `0-9A-Fa-f`), converti par `strtoull(s, &end, 16)` (`0x140005970`).
4. Calcul du serial attendu depuis le username, comparaison 64 bits `cmp rax,rsi` (`0x140001715`) → `[+] Registration Successful!` sinon `[X] Invalid Serial!`.

## Comment on trouve

**Ancrage** : `objdump -d -M intel analysis/crackme.exe > analysis/crackme.asm` (IDA absent de cette machine), puis on part des `lea rcx,[…0x1400195a0]` (« Username: ») dans `main` (~`0x140001259`).

### 1. Hash du username (`0x140001610`–`0x140001661`)

Pour chaque octet `c` à l'index `i` :

```asm
ror  r9,3                 ; r9 = ror64(r9,3)
xor  r9,r8                ; r9 ^= c
; ecx = (i mod 7)*8  (div par 7 via mul 0x24924925, d'où le bloc sub/shr/imul 7)
shl  rax,cl               ; rax = c << ((i%7)*8)
xor  rax,r11 ; imul rax,r14   ; rax = ((c<<..) ^ r11) * 0x100000001b3   (prime FNV-64)
add  r9,rax
mov  r11,r9 ; not r9 ; sub r9,r15 ; xor r11,rax
```

Init : `r9=0xfedcba9876543210`, `r11=0x0123456789abcdef`, `r15=0x61c8864e7a143579`. En sortie : `m = f(r9 ^ r11)`.

### 2. Fonction `f` (`0x140001a40`)

- substitution **octet par octet avec la S-box AES** (table à `0x140019410` : `63 7c 77 7b …`, reconnue d'emblée) sur les 8 octets ;
- puis 3 tours ARX sur les moitiés 32 bits (`lo`, `hi`) : `ror 25`, constantes `0x9e3779b9`, `0x3c6ef372`, `-0x255992d5`, `0x78dde6e4`, rotations 13/19 ; résultat `(e3<<32) | (rol13(..) ^ e2)`. Voir `f()` dans le solveur (transcription 1:1 de l'asm).

### 3. Statistiques du nom (`0x140001690`)

Compteurs : `L` = lettres, `D` = chiffres, `O` = autres (`-`, `_`).

### 4. Assemblage final (`0x1400016de`–`0x140001709`)

```
rcx = ((((L<<16) ^ D) << 16 ^ O) << 16) ^ m
rcx += len(user) * 0x12345678
serial = f(rcx)         ; affiché en hexa 16 chiffres
```

Exemple `petik` : L=5, D=0, O=0, len=5 → serial `92D006EB3EF68BB4`.

### Pièges

- Chaînes obfusquées en XOR 0x5A (pas de `strings` utile).
- Division par 7 compilée en multiplication magique (`0x24924925`) : le vrai calcul est `i % 7`.
- Les moitiés de `f` : `shr rcx,0x13 | shl eax,0xd` est une rotation 32 bits (rol 13), pas un décalage 64 bits.
- Le serial est comparé comme entier : majuscules/minuscules hex équivalentes.

## Vérification

Pas de GDB ni de debugger utilisé (analyse 100 % statique + Wine ; le binaire a de l'anti-debug).

```bash
printf 'petik\n92D006EB3EF68BB4\n\n' | xvfb-run -a /usr/lib/wine/wine64 analysis/crackme.exe
# [+] Registration Successful!
printf 'petik\n0000000000000000\n\n' | xvfb-run -a /usr/lib/wine/wine64 analysis/crackme.exe
# [X] Invalid Serial!
python3 -I tools/longwiner123-solve.py --user Cr4ck_Me-1 --check analysis/crackme.exe
# serial=90D50E4504747A0D → [+] Registration Successful!
```

## Notes

`wine` n'est pas dans le PATH de la machine : `/usr/lib/wine/wine64` est utilisé directement (préfixe `WINEPREFIX` hors `/tmp`). Message `rundll32.exe … c0000135` au premier lancement : bénin.
