# CodeBrewBeans — The Barista's Secret

- ORIGIN : [`ORIGIN.yml`](ORIGIN.yml) · [crackmes.one](https://crackmes.one/crackme/69b878e2ddd6176826ae8a22)
- Auteur : CodeBrewBeans · Plateforme : Windows PE64 console (MinGW-w64 GCC 14.2), SHA-256 `535513fb…7cb4`

| Fichier | Rôle |
|---|---|
| `original/cb_baristas_secret_x64.exe` | binaire d'origine (intact) |
| `tools/baristas-secret-solve.py` | keygen (numpy) + `--check` via Wine |

## Réponse

Pas de username (donc pas de `petik` ici) : la clé ne dépend de rien.

```
BREW-001454BF-C0EBBAFD-B59CC8DF
```

```bash
python3 -I tools/baristas-secret-solve.py [-q] [--start N] [--check]
```

`--start N` donne d'autres clés valides (il y a ~4096 solutions pour le bloc A).

## Premier regard

`file` : PE32+ console x86-64. `strings` : bannière `License Key Format: BREW-XXXXXXXX-XXXXXXXX-XXXXXXXX`, `Access granted`, `FLAG: CODEBREW{%s}`, `Wrong recipe`. Les chaînes internes (marque, préfixe, clés) sont XORées avec `0x13` (`P|wvQavdv...` dans `strings` = bruit).

## Flow

`main` → `anti_debug` → `fgets` → `validate(buf)` (0x140001c54) → succès : affiche `CODEBREW{<buf+5>}`.

## Comment on trouve

Ancrage : `objdump -d -M intel original/*.exe` (symboles MinGW présents : `validate`, `check1/2/3`, `parse_blocks`, `deobf`, `brew_hash`, `anti_debug`). Pas d'IDA/GDB/x64dbg utilisés (100 % statique + Wine).

1. **`deobf`** (0x140001806) : `out[i] = in[i] ^ key`, clé `0x13` (`r8d=0x13`). Décodage des blobs `.rdata` : `_prefix`(0x140005067, 5 o) = `BREW-`, `_k1`(0x140005058, 8 o) = `espresso`, `_k2`(0x140005060, 7 o) = `arabica`, `_brand` = `CodeBrew`.
2. **`parse_blocks`** (0x1400018ce) : vérifie le préfixe `BREW-`, puis 3 blocs de 8 caractères hex (`0-9a-fA-F`, `strtoul` base 16) séparés par `-` → `a`, `b`, `c`. Piège : `strlen(reste) > 7` seulement, pas de contrôle de fin de chaîne.
3. **`check1`** (0x140001a4b) : `b == a ^ 0xc0ffee42`.
4. **`check2`** (0x140001a68) : `c ^ LE32("espr") ^ LE32("esso") ^ LE32("arab") == 0xcafebabe` → `c = 0xcafebabe ^ 0x72707365 ^ 0x6f737365 ^ 0x62617261 = 0xB59CC8DF`. (octets lus en little-endian par `or`/`shl 8/16/24`.)
5. **`check3`** (0x140001bc6) : buffer 8 octets = `a` LE puis `b` LE ; `brew_hash` (0x140001870) :
   ```
   h = 0xc0ffee42
   pour chaque octet: h ^= octet*0x9e3779b1 ; h = rol32(h,13) ; h -= 0x3f001200
   ```
   et on exige `h & 0xfffff == 0xdecaf`. Pas d'inverse simple : brute-force de `a` sur 2^32 (b en découle), vectorisé en numpy ; ~1 chance sur 2^20 par candidat, la 1re solution est `a=0x001454BF` → `b=0xC0EBBAFD`.
6. **`anti_debug`** (0x1400016d0) : `IsDebuggerPresent`, `NtGlobalFlag & 0x70` (PEB+0xBC), et chronométrage d'une boucle LCG (QPC, seuil 3,0 s) alimentent `_poison` ; si non nul, `validate` renvoie faux **même avec la bonne clé**. Hors debugger, `_poison = 0`.

Exemple pas à pas : a=`001454BF` → b = `001454BF ^ C0FFEE42` = `C0EBBAFD` ; c = `B59CC8DF`.

## Vérification

Wine (`/usr/lib/wine/wine64`, sous `xvfb-run -a`), préfixe dédié :

```bash
printf 'BREW-001454BF-C0EBBAFD-B59CC8DF\n\n\n' | xvfb-run -a wine64 original/cb_baristas_secret_x64.exe
# ✓ Your brew is flawless. Access granted.   FLAG: CODEBREW{001454BF-C0EBBAFD-B59CC8DF}
printf 'BREW-001454BF-C0EBBAFD-B59CC8DE\n\n\n' | ...   # dernier bloc -1
# ✗ Wrong recipe. The coffee gods are displeased.
```

Les deux cas ont été exécutés réellement contre l'exe d'origine.

## Notes

- Ne pas lancer sous debugger : `_poison` fait échouer la validation.
- Le flag affiché est simplement la clé sans `BREW-`.
