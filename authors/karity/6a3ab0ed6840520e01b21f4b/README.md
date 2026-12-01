# karity's karity (F)

| | |
|---|---|
| **ID** | [`6a3ab0ed6840520e01b21f4b`](https://crackmes.one/crackme/6a3ab0ed6840520e01b21f4b) · [`ORIGIN.yml`](ORIGIN.yml) |
| **Auteur** | karity |
| **Plateforme** | Windows PE64 console, C/MinGW (non packé) |
| **SHA-256** | `362c21c8c37086d2590491abb12d3f2846a9252c5514147efa36aeac333c5440` |

| Fichier | Rôle |
|---|---|
| `original/karity-crackme-F.exe` | binaire d'origine (intact) |
| `tools/karity-solve.py` | solveur : lit les tables dans le PE, inverse le réseau |

## Réponse

Pas de nom d'utilisateur : un seul mot de passe (30 caractères), lu sur stdin après `input: `.

```
KARITY{1nv3rt_th3_n0rm_fl0w!!}
```

```bash
python3 -I tools/karity-solve.py        # affiche octets + flag
python3 -I tools/karity-solve.py -q --check   # lance aussi le .exe sous wine
```

## Premier regard

- `file` : PE32+ console x86-64 MinGW ; imports minimaux (`KERNEL32`, `msvcrt` : `fprintf`, `fwrite`, `strlen`…), pas de packer.
- `.rdata` : `input: `, `the weights line up. good!` (succès) et 10 messages d'échec (`nope. try again.`, `i wasn't taught that.`…) → thème « réseau de neurones / poids ».
- Au VA `0x14000a180` : 30 qwords (la cible) ; aux VA `0x14000a280/2c0/300/340` : 4 tableaux de 5 pointeurs (poids/biais par round).

## Flow

`main` (`0x140008300`) :

1. affiche `input: `, lit la ligne (fgets-like `0x140008218`), retire `\r\n` ;
2. si la longueur ≠ 30 (`cmp r8d,0x1e` en `0x1400083bb`) : calcule un FNV-1a 32 bits (`0x811c9dc5`, `*0x1000193`) de l'entrée, `hash % 10` choisit un message d'échec dans la table `0x14000a120` ;
3. sinon : chaque octet → qword `x[0..29]`, puis **5 rounds** (boucle jusqu'à `0x14000a368`) ;
4. compare `x` aux 30 qwords de `0x14000a180` ; égalité → « the weights line up. good! ».

## Comment on trouve

Ancrage : `objdump -d -M intel original/karity-crackme-F.exe`, lecture de `main` (l'outil `decc` n'était pas disponible dans l'environnement : analyse faite sur le désassemblage). Les tables sont lues avec offset fichier = VA − `0x14000a000` + `0x7e00` (section `.rdata`).

Round `r`, avec `x` (30 valeurs) :

```
; couche 1 (30x30) — 0x140008450..0x140008495
y[i] = (B1[r][i] + Σ_j W1[r][i][j]*x[j]) mod 256        ; ligne = 0xf0 octets, imul 64 bits + reste signé ramené dans [0,255]
; couche 2 (15x15) — 0x1400084d0..0x14000852a
a    = B2[r][i] + Σ_{j<15} W2[r][i][j]*y[j]
z[i] = (max(a,0) + y[15+i]) mod 256                     ; ReLU (cmovs) + connexion résiduelle
; mélange — 0x140008537..0x140008618
x_new = z[0..14] ++ y[0..14]
```

Les 4 tableaux de pointeurs : `0x14000a280` = B2, `0x14000a2c0` = W2, `0x14000a300` = B1, `0x14000a340` = W1.

**Inversion** (c'est le « invert the norm flow » du flag) : en partant de la cible `T` :

1. `z = T[0..14]`, `y[0..14] = T[15..29]` (ce sont des copies) ;
2. `y[15+i] = z[i] − max(B2 + W2·y[0..14], 0) mod 256` : tout est connu → `y` complet ;
3. `y = B1 + W1·x mod 256` : système linéaire 30x30 sur ℤ/256 ; résolu par élimination de Gauss avec pivots impairs (inversibles mod 256) — ça passe sans blocage ;
4. on répète sur les 5 rounds en sens inverse (`x` retrouvé devient la cible du round précédent).

À la fin on obtient 30 octets ASCII : `KARITY{1nv3rt_th3_n0rm_fl0w!!}`. Le solveur contrôle aussi `forward(x) == T` en rejouant le réseau direct.

Pièges : le reste signé (`sar/shr 0x38/movzx/sub` + `cmovs +256`) est simplement un modulo 256 mathématique ; la ReLU s'applique **avant** l'ajout résiduel ; le biais de la couche 2 est dans la table `a280` (et non `a2c0`).

## Vérification

Binaire d'origine sous `xvfb-run -a /usr/lib/wine/wine64 original/karity-crackme-F.exe` (stdin) :

| Entrée | Sortie |
|---|---|
| `KARITY{1nv3rt_th3_n0rm_fl0w!!}` | `input: the weights line up. good!` |
| `KARITY{1nv3rt_th3_n0rm_fl0w!!x}` (31 car.) | `input: i wasn't taught that.` |
| `petik` | `input: nope. try again.` |

(Le message d'erreur `wine: failed to load … syswow64\ntdll.dll` est du bruit de préfixe Wine, sans effet.)

## Notes

- Pas de GDB ni de debugger live : reverse 100 % statique + preuve Wine.
- Pas de username, donc pas d'exemple `petik` valide ; `petik` seul est rejeté (longueur ≠ 30).
