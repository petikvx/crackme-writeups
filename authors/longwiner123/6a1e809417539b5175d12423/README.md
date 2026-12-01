# LongWiner123's Hard CME 2

| | |
|---|---|
| **ID** | [`6a1e809417539b5175d12423`](https://crackmes.one/crackme/6a1e809417539b5175d12423) · [`ORIGIN.yml`](ORIGIN.yml) |
| **Auteur** | LongWiner123 |
| **Plateforme** | Windows x86-64, PE32+ console |
| **SHA-256 (7z)** | `b8e169b56a21712dd569a6d014f03022e17c33f899e417e900feb11c7d17649f` |
| **SHA-256 (Crackme.exe)** | `80841afe099a864e83e05c0169de0e720561f0c0a013e8aaf63e9cf8659b27be` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/crackme.7z` | archive d'origine (mot de passe `crackmes.one`), non modifiée |
| `analysis/extract/crackme/` | contenu extrait : `Crackme.exe`, `j/d1.bin`, `d/d2.bin`, `k/d3.bin`, README de l'auteur |
| `tools/longwiner123-solve.py` | solveur (`-q`, `--check`) |

## Réponse

Clé **fixe** (pas de nom d'utilisateur, donc pas de `petik` ici — `petik` donne *ACCESS DENIED*) :

```
V1RTU4L_M4CH1N3_5T4CK
```

```bash
python3 -I tools/longwiner123-solve.py -q
python3 -I tools/longwiner123-solve.py -q --check analysis/extract/crackme/Crackme.exe
```

## Premier regard

- `file` : PE32+ console x86-64. L'archive contient `Crackme.exe` et trois dossiers `j/`, `d/`, `k/` avec un `.bin` chacun ; le README de l'auteur dit « trois fichiers → un résultat ».
- `strings` : `%sj\d1.bin`, `%sd\d2.bin`, `%sk\d3.bin`, `Decoding verification layers...`, `Enter key:`, `ACCESS GRANTED/DENIED`. Le binaire doit être lancé avec les `.bin` à côté (chemin du exe + `j\d1.bin`…).
- Pas d'IDA dispo sur la machine de travail : lecture à l'`objdump -d -M intel` (binaire non stripé en fonctions mais sans symboles ; adresses image base `0x140000000`).

## Flow (`main` ≈ `0x140001000`)

1. `GetModuleFileNameA`, troncature au dernier `\` → dossier du exe.
2. `0x140001460` (snprintf) construit les 3 chemins, `0x140001c80` charge chaque fichier (taille, malloc, fread ; copie dans `+8`).
3. `0x140001b20` → 3× `0x140001b90` : décodage in-place de chaque blob (clé = `qword[0x14001b848 + 8*idx]`).
4. `0x140001a40` : assemble les trois blobs en un buffer « attendu » (+0x78 dans le contexte, longueur à +0x2478).
5. `0x140001dc0` : longueur > 0 ; puis lecture de la saisie (`fgets`), suppression des blancs finaux, comparaison longueur + octets avec le buffer assemblé (`0x140001320` : `cmp eax,ecx` octet par octet) → `ACCESS GRANTED` / `DENIED`.

## Comment on trouve

**Décodage d'un blob** (`0x140001b90`, extrait commenté) :

```asm
mov  r10,[r10+rdi*8]        ; r10 = K = table[0x14001b848][idx]
loop:                       ; r9 = i
 lea  ecx,[r9-4]; and ecx,7; shl ecx,3
 mov  rax,r10; shr rax,cl
 xor  [buf+i],al            ; b ^= (K >> (((i-4)&7)*8)) & 0xff
 ror  byte [buf+i],3        ; b = ror8(b,3)
 mov  ecx,r9d; and ecx,7; shl ecx,3
 shr  rax(K),cl
 xor  [buf+i],al            ; b ^= (K >> ((i&7)*8)) & 0xff
```

Clés lues dans `.rdata` (`objdump -s`, 0x14001b848) :
`0x564D3558AABBCCDD` (d1), `0xABCD1234DEADBEEF` (d2), `0x9988776655443322` (d3).

**Assemblage** (`0x140001a40`) : pour chaque blob décodé, les 2 premiers octets = longueur u16 LE (plafonnée à `0x7FE`, `0xFFE`, `0xBFE`), puis les données ; les trois morceaux sont concaténés dans l'ordre d1, d2, d3 (total < `0x2400`). Les `.bin` font 2048/4096/3072 octets : presque tout est du remplissage, seules quelques dizaines d'octets utiles → la clé fait 21 caractères.

**Piège** : « Not all data is what it seems » — les blobs ressemblent à du bruit, mais le contenu utile est tout au début après décodage ; le reste est du bruit à ignorer grâce au champ longueur.

Le solveur reproduit exactement ces 3 étapes et sort `V1RTU4L_M4CH1N3_5T4CK`.

## Vérification

Wine (`/usr/lib/wine/wine64` + `xvfb-run`, `WINEPREFIX` dédié), exécuté depuis le dossier extrait :

| Entrée | Sortie |
|---|---|
| `V1RTU4L_M4CH1N3_5T4CK` | `*** ACCESS GRANTED ***` / `Key verified successfully.` |
| `petik` | `*** ACCESS DENIED ***` / `Invalid key.` |

## Notes

- Pas de session GDB ni x64dbg ; analyse 100 % statique + preuve Wine.
- La clé ne dépend pas de l'utilisateur ; elle dépend uniquement des trois `.bin` livrés (les modifier change la clé attendue).
- `original/` n'a pas été modifié ; l'extraction est sous `analysis/extract/`.
