# ZerglZero's The First iOS Crackme

| | |
|---|---|
| **ID** | [`69bca57849fa49a2a2602210`](https://crackmes.one/crackme/69bca57849fa49a2a2602210) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | ZerglZero (local : `zerglzero`) |
| **Plateforme** | iOS, Mach-O arm64 (PIE) dans une IPA, Objective-C / UIKit |
| **SHA-256 (IPA)** | `06c5427680d52e79f26b47d1a63de737adb5f3691e49964182aa646490d3987a` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/iOSCrackme.ipa` | IPA d'origine (non modifiée) |
| `tools/zerglzero-ios-solve.py` | solveur (clé constante) + `--check` |
| `tools/zerglzero-ios-emu.py` | preuve : exécute les stages du Mach-O d'origine sous Unicorn arm64 |
| `tools/zerglzero-ios-disasm.py` | parse Mach-O + désassemble `__text` avec capstone (génère le listing) |
| `analysis/keyvalidator-arm64.asm` | listing `+[KeyValidator …]` (stages 1 à 5) |

## Réponse

Pas de nom d'utilisateur : la clé est **constante**.

```text
CM-7F3A-X9Z2-K4Q8
```

```bash
python3 tools/zerglzero-ios-solve.py -q --check     # → CM-7F3A-X9Z2-K4Q8
python3 tools/zerglzero-ios-emu.py original/iOSCrackme.ipa CM-7F3A-X9Z2-K4Q8
```

## Premier regard

```bash
unzip original/iOSCrackme.ipa -d /tmp/ipa
file /tmp/ipa/Payload/iOSCrackme.app/iOSCrackme   # Mach-O 64-bit arm64 executable, PIE
strings -n 4 …/iOSCrackme | grep -i stage
```

Les noms de méthodes ObjC sont intacts : `+[KeyValidator validate:]`, `stage1_length:`, `stage2_structure:`, `stage3_checksum:`, `stage4_xorBlob:`, `stage5_rollingHash:`, ainsi que `+[AntiDebug checkPtrace]` / `startWatchdog` (ptrace, sans effet sur la clé). Chaînes UI : « Find the key. Prove yourself. », « Enter key... », « Key cannot be empty. ».

## Flow

`-[ViewController validateKey]` lit le `UITextField` et appelle `+[KeyValidator validate:]`, qui enchaîne les 5 stages en court-circuit (`cbz w0` → échec, sinon animation d'échec) :

```asm
100005d5c  validate:  ; x0=classe, x2=NSString (copiée par 0x1000063cc)
100005d80  bl stage1 ; cbz w0, fail
100005d90  bl stage2 ; cbz …
100005da0  bl stage3 ; cbz …
100005db0  bl stage4 ; cbz …
100005dc0  bl stage5 ; → résultat
```

## Comment on trouve

Aucun outil IDA/Hex-Rays ici : `file`/`strings`, puis `tools/zerglzero-ios-disasm.py` (parse des load commands Mach-O, table des symboles, capstone sur `__text`) → listing `analysis/keyvalidator-arm64.asm`. Les stubs ObjC se reconnaissent par leur usage : `0x100006840` = `-length`, `0x100006620` = `-characterAtIndex:`, `0x1000063cc` = copie/retain de la chaîne, `0x1000063c0` = release.

**Stage 1 (`0x100005de8`)** : `cmp x0, #0x11` → longueur **17**.

**Stage 2 (`0x100005e08`)** : préfixe `substringToIndex:3` comparé (`isEqualToString:`) à un CFString en `__const` (`0x10000c2c8`, longueur 3). Le pointeur est un fixup chaîné : une fois décodé (`0x2000000000092aa` → offset `0x92aa`) on lit `CM-`. Puis `charAt(7) == '-'` et `charAt(12) == '-'` (`cmp w0, #0x2d`). Enfin une boucle sur i ≥ 3 saute les indices d'un `NSArray` littéral (`__objc_arrayobj` : 0, 1, 2, 7, 12) et exige un caractère de `alphanumericCharacterSet` pour les autres. Format : `CM-XXXX-XXXX-XXXXX`.

**Stage 3 (`0x100005fe4`)** : somme des octets aux indices **pairs** (`add x20, x20, #2`) == `0x242` (578).

**Stage 4 (`0x100006060`)** : `charAt(3) == 0x37` (`'7'`), puis pour i = 0..11 :
`blob[i+1] == ((i + 0xac) ^ key[4+i]) & 0xff`, avec `blob` à `0x100009220` (octet 0 non utilisé, `__cstring`) :
`ea 9e ef 82 e8 88 e8 81 99 fe 82 e6`. Donc `key[4+i] = blob ^ (0xac+i)` :

| i | blob | 0xac+i | char |
|---|---|---|---|
| 0..3 | ea 9e ef 82 | ac ad ae af | `F 3 A -` |
| 4..7 | e8 88 e8 81 | b0 b1 b2 b3 | `X 9 Z 2` |
| 8..11 | 99 fe 82 e6 | b4 b5 b6 b7 | `- K 4 Q` |

(l'index 7 de la clé vaut bien `-`, cohérent avec le stage 2). On obtient `CM-7F3A-X9Z2-K4Q?`.

**Stage 5 (`0x1000060ec`)** : FNV-1a modifié, `h=0x811c9dc5`, `r=0` ; pour chaque octet `h = ((h ^ c) * 0x01000193) ^ r ; r += 0x9e3779b9` ; test final `h == 0x7db85890`.

**Dernier caractère (index 16)** : seul libre. Stage 3 contraint la somme des indices pairs, stage 5 le hash ; le solveur teste les 62 alphanumériques, une seule valeur passe : `8`. Réponse : `CM-7F3A-X9Z2-K4Q8`.

Exemple « petik » : sans objet, aucune entrée utilisateur ne dérive la clé.

## Vérification

Pas d'appareil iOS ni d'émulateur : l'app ne tourne pas sous Linux. Preuve réalisée à la place :

1. `tools/zerglzero-ios-solve.py --check` : réimplémentation Python des 5 stages, tous vrais.
2. `tools/zerglzero-ios-emu.py` : exécute **les vraies fonctions** `stage1/3/4/5` du Mach-O d'origine sous Unicorn (stubs ObjC `length`/`characterAtIndex:`/retain/release hookés) :

```text
$ …emu.py original/iOSCrackme.ipa CM-7F3A-X9Z2-K4Q8   → stage1..5 = 1, rc=0
$ …emu.py original/iOSCrackme.ipa CM-7F3A-X9Z2-K4Q9   → stage3 = 0, stage5 = 0, rc=1  (KO)
```

**Limite** : le stage 2 (appels ObjC `substring`/`isEqualToString:`/`NSArray`/`NSCharacterSet`) n'est pas émulé, seulement vérifié par la réimplémentation Python ; la clé n'a pas été saisie dans l'app réelle sur iOS.

## Notes

- Aucun GDB / x64dbg / IDA utilisé.
- Anti-debug `ptrace` présent mais non pertinent pour le calcul statique.
- Piège : le pointeur du CFString est un fixup chaîné (pas une adresse directe), `strings` seul donne `CM-` collé à d'autres chaînes.
