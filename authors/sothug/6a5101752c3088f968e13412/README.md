# SoThUg's 1/10 C++ KeygenMe

| | |
|---|---|
| **ID** | [`6a5101752c3088f968e13412`](https://crackmes.one/crackme/6a5101752c3088f968e13412) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur (site)** | SoThUg (local : `sothug`) |
| **Plateforme** | Windows PE64, console, C++ (MSVC, CRT statique) |
| **SHA-256** | `9d866aec2d1a022a3b2c80e0abd40ed516fe0345b47bcd6291ab533d230ad255` |
| **Mot de passe ZIP** | `crackmes.one` |

## Contenu du dossier

| Fichier | Rôle |
|---|---|
| `original/keygenme.exe` | binaire d'origine (non modifié) |
| `tools/sothug-solve.py` | keygen name → serial + preuve live Wine (`--check`) |

## Réponse

Keygen **name → serial** (30 caractères, tirets/espaces ignorés, casse ignorée).

| name | serial |
|---|---|
| `petik1` | `D4MBJSCVV5NYF9HT5XD4WP658AS3LB` (= `D4MBJ-SCVV5-NYF9H-T5XD4-WP658-AS3LB`) |

`petik` seul est **refusé** (pas de chiffre, cf. règles du nom) → l'exemple est `petik1`.

```bash
python3 tools/sothug-solve.py                 # petik1
python3 tools/sothug-solve.py -n Foo_42 -q    # serial seul
python3 tools/sothug-solve.py --check         # preuve live (xvfb-run + wine64) : cas OK et KO
```

Dépendances Python : `unicorn`, `pefile`.

## Premier regard

```bash
file original/keygenme.exe        # PE32+ x86-64 console
strings -n 4 original/keygenme.exe | grep -i 'name\|serial\|discord'
```

- Bannière : `keygenme : discord ld8z`, prompts `name: ` / `serial: `.
- Les messages de succès / échec **ne sont pas** en clair : ils sont chiffrés dans `.rdata`
  (`0x140025460` = succès, `0x140025470` = mauvais serial, `0x140025498` = mauvais nom) et déchiffrés à la volée
  (appels à `0x140002550` / `0x1400022e0` / `0x140002070`). Une fois déchiffrés (turc) :
  `bravo dostum`, `o isme yanlış serial girdin kanki`, `hatalı isim girdin bro`.
- Alphabet de 32 caractères à `0x1400254b8` : `ABCDEFGHJKLMNPQRSTUVWXYZ23456789` (base32 sans `I`, `O`, `0`, `1`).
  C'est lui qui trahit le format du serial.
- Anti-debug : `IsDebuggerPresent`, `CheckRemoteDebuggerPresent`, `NtQueryInformationProcess` (classes 7, 0x1e, 0x1f),
  dans `0x140003820` (appelée 4 fois depuis `main` avec des « magics »). Voir Notes.

## Flow

`main` ≈ `0x1400058xx–0x140006xxx` :

1. affiche `name: `, lit le nom ;
2. `0x140004e10` : trim + validation + **mise en MAJUSCULES** du nom ;
3. affiche `serial: `, lit le serial ; chaque caractère est : ignoré si `-` ou espace, passé en majuscules, puis
   cherché dans l'alphabet des 32 caractères (sinon échec) ; il faut **exactement 30** caractères retenus ;
4. `0x140004880(out, nom)` calcule le serial attendu ; `0x140005640(nom, serial)` re-valide le serial
   (décodage base32, CRC16, caractère de contrôle) ; puis comparaison octet à octet des deux chaînes ;
5. test du drapeau anti-debug global `0x140038360` (doit rester 0), puis message de succès.

## Comment on trouve

### Ancrage

Pas de symboles : on part des chaînes `name: ` / `serial: ` (`0x140025784`, `0x140025790`) et de leurs xrefs avec
`objdump -d -M intel original/keygenme.exe > d.asm` puis `grep 140025790 d.asm` → `main` (`0x140005bc2`).
(`decc` / MCP `ida` indisponibles sur cette machine : lecture directe de l'asm.)

### 1. Règles sur le nom — `0x140004e10`

Boucles de trim (`isspace` = `0x14000edf0`) puis, sur le résultat :

```asm
lea  rax,[rcx-4]          ; longueur - 4
cmp  rax,0x18 / ja fail   ; => 4 <= len <= 28
call 0x14000eb30          ; isalnum ?     (masque ctype 0x107)
cmp  al,'_' / cmp al,'-'  ; ... ou '_' ou '-'
call 0x14000ebe0          ; isalpha ?     (masque 0x103)  -> flag bpl
call 0x14000ec90          ; isdigit ?     (masque 0x4)    -> flag sil
call 0x14000f118          ; toupper -> écrit en place [rbx]
...
test bpl,bpl / test sil,sil  ; il faut au moins 1 lettre ET 1 chiffre
```

Donc `petik` (aucun chiffre) → `hatalı isim girdin bro`. Piège : la fonction `0x14000f118` est un **toupper**
(le nom est passé en majuscules), ce qui change complètement le serial : `petik1` et `PETIK1` donnent le même serial,
mais pas `petik1` « tel quel ».

### 2. Format du serial — `0x140005640` (validation) / `0x140003980` (encodage)

`0x140003980` est un base32 maison (alphabet `0x1400254b8`) sur **18 octets** → 29 caractères
(144 bits = 28,8 × 5), + un 30ᵉ caractère de contrôle ajouté par `0x1400052c0`. Layout des 18 octets décodés :

```
octets 0..15  : payload (16 octets)           <- dérivé du nom
octets 16..17 : CRC = 0x140005050(nom, payload), little-endian
caractère 30  : 0x140004780(nom, 29 premiers car., CRC)   (hash -> & 0x1f -> alphabet)
```

`0x140005050` : CRC16 (poly `0xA001`, init `0xD00D`) sur les octets du nom, puis sur les 16 octets du payload,
puis `xor` avec `3d90(0x1d)` et `(len<<8)|len`.
`0x140003d90` est un mélangeur (table de 32 dwords à `0x1400253e0`, constantes `0x9e3779b9`, `0x7feb352d`,
`0x846ca68b`…) qui, au passage, mélange le drapeau anti-debug `0x140038360` (voir Notes).

### 3. Le payload — `0x140004880` → `0x1400049c0` → `0x140004130`

`0x140004880(out, nom)` :

```asm
call 0x1400049c0          ; payload[16] = f(nom)   (pseudo-cipher de type ARX, 24 tours, 4 dwords d'état
                          ;                         initialisés par 0x140004130 à partir des octets du nom)
call 0x140005050          ; crc = CRC16(nom, payload)
mov  [rbp-0x10],bl / [rbp-0xf],bh   ; octets 16..17 = crc
call 0x140003980          ; base32 -> 29 car.
call 0x140004780          ; caractère de contrôle
call 0x1400052c0          ; push_back
```

Le payload dépend **uniquement du nom** (pas de sel, pas de date) : le serial est donc une fonction pure du nom
(en majuscules) et la clé est unique par nom, pas de « famille » de serials valides.

### 4. Pourquoi émuler plutôt que porter

`0x140004130` + `0x1400049c0` + `0x140003d90` représentent ≈ 600 lignes d'asm (rotations variables, `mul` 64 bits,
constantes) : un portage Python à la main est long et fragile. Le solveur charge donc l'image PE sous
**Unicorn** (sections mappées à `0x140000000`, `std::string` MSVC reconstruites : buffer 16 | size | capacity),
hook `operator new` (`0x140008e00`) / `delete` (`0x140008e50`) / cookie (`0x1400090e0`) et appelle
directement `0x140004880(out, nom_MAJUSCULES)`. Le résultat est le serial.

Auto-cohérence vérifiée : `0x140005640(nom, serial)` appelée sous Unicorn renvoie `1` pour le serial généré et
`0` si l'on modifie le dernier caractère.

### Pièges rencontrés

- **toupper caché** : mon premier serial (nom en minuscules) était faux en live ; on a comparé `petik1`,
  `PETIK1`, `petik1\r`, … sous l'émulateur : seul `PETIK1` redonne la valeur vue sur le binaire réel
  (leak de la valeur attendue via une copie patchée sous `/tmp`, jamais dans `original/`).
- Messages chiffrés : `strings` ne montre ni succès ni échec.
- Les 3 premiers tests Wine « KO » étaient simplement des serials calculés pour un mauvais nom ; ne pas conclure à
  un souci d'anti-debug avant d'avoir le bon serial.

## Vérification

```bash
$ python3 tools/sothug-solve.py --check
name   = petik1
serial = D4MBJSCVV5NYF9HT5XD4WP658AS3LB   (tirets/casse ignorés : D4MBJ-SCVV5-NYF9H-T5XD4-WP658-AS3LB)
OK  -> bravo dostum
KO  -> o isme yanlÄ±s serial girdin kanki        # dernier caractère modifié (affichage latin1 d'un message UTF-8/cp1254)
```

Autres cas sur le binaire d'origine (Wine 64 + `xvfb-run`) :

| name | serial | résultat |
|---|---|---|
| `petik1` | `D4MBJSCVV5NYF9HT5XD4WP658AS3LB` | `bravo dostum` |
| `abc-9` | `PYL7L4ZUYJX94DPE4SK8VUDWY875LT` | `bravo dostum` |
| `petik1` | `D4MBJSCVV5NYF9HT5XD4WP658AS3LA` (dernier car. changé) | `o isme yanlış serial girdin kanki` |
| `petik` | *(n'importe lequel)* | `hatalı isim girdin bro` (pas de chiffre) |

Aucun screenshot (console pure) ; sorties collées ci-dessus.

## Notes

- **Anti-debug** (`0x140003820`) : si un débogueur est détecté, `0x140005260` met à jour un drapeau global
  `0x140038360` ; ce drapeau est (a) mélangé en silence dans `0x140003d90` (donc dans tout le calcul) et (b) testé
  explicitement avant le message de succès. Sous Wine aucun des tests ne se déclenche (le binaire d'origine passe
  tel quel) ; sous un vrai débogueur il faudrait neutraliser `3820`. Le solveur n'est pas concerné : il suppose
  le drapeau à 0 (état normal).
- Ce n'est pas un keygen « par caractère » ni un simple CRC : le payload est un petit chiffrement ARX du nom.
- Pas de GDB ni x64dbg/MCP IDA utilisés (analyse statique `objdump` + émulation Unicorn + preuve Wine) : pas de
  section « Debug GDB ».
- Le binaire sous `original/` n'a jamais été modifié ; les copies patchées servant à *leaker* l'attendu étaient sous `/tmp`.
