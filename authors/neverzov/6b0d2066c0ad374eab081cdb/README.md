# neverzov's best crackme for begginer (XOR)

| | |
|---|---|
| **ID** | [`6b0d2066c0ad374eab081cdb`](https://crackmes.one/crackme/6b0d2066c0ad374eab081cdb) · [`ORIGIN.yml`](ORIGIN.yml) |
| **Auteur** | neverzov |
| **Plateforme** | Windows PE64 (x86-64), console, C++ MSVC (iostream) |
| **SHA-256** | `0380c2e06f1a9ced62381f33c13b0f3702a76f82a76ba3b161766361236494b0` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/best_crackme.exe` | binaire d'origine (non modifié) |
| `tools/best-crackme-solve.py` | solveur + `--check` (émulation Unicorn de la vraie `main`) |

## Réponse

**Mot de passe : `ya_pidor`** (8 caractères, pas de user/login).

```bash
python3 tools/best-crackme-solve.py          # password = ya_pidor
python3 tools/best-crackme-solve.py -q       # ya_pidor
python3 tools/best-crackme-solve.py --check  # exécute la main du PE avec ce mot de passe -> "Correct!"
```

## Premier regard

- `file` : PE32+ console x86-64 ; peu de strings : `hi? its crackme for improve ur decryption skill`, `write down ur guess: `.
- Pas de chaîne « Correct » / « Wrong » en clair : les messages sont **chiffrés par XOR** et déchiffrés à l'exécution avec… le mot de passe saisi comme clé.

## Flow

`main` = `0x140001290` (`objdump -d -M intel`). Les constantes sont des immédiates dans le code, pas dans `.rdata`.

1. affiche la bannière, `Sleep(1000)`, affiche `write down ur guess:`, lit `s` (`std::string`) ;
2. clé 1 = les 4 octets du `float( 2 * (len(s)/3) )` ;
3. copie de `s` XORée cycliquement avec la clé 1, comparée (`memcmp`, taille 8 obligatoire) au blob `B1` ;
4. si égal : blob `OK` XOR `s` (clé cyclique) est affiché ; sinon blob `KO` XOR `s`.

## Comment on trouve

**Ancrage** : `main` à `0x140001290`. Le compteur `imul 0x55555556` (division par 3) au début, puis des `mov DWORD PTR [rsp+..], imm` empilent les blobs.

```asm
140001320  mov  eax,0x55555556     ; len/3 (division magique)
140001325  imul DWORD PTR [rbp-0x70] ; [rbp-0x70] = s.size()
...        add  edx,edx           ; *2
140001331  movd xmm0,edx ; cvtdq2ps ; -> float(2*(len/3)) stocké en [rsp+0x30]
...
140001440  div  rcx               ; i % 4 (clé de 4 octets = les octets du float)
140001458  xor  BYTE PTR [r10+r9],al   ; copie[i] ^= key1[i%4]
...
140001585  mov DWORD PTR [rsp+0x28],0x30df6179
14000158d  mov DWORD PTR [rsp+0x2c],0x32ef6469   ; B1 = 79 61 df 30 69 64 ef 32 (LE)
1400015d4  cmp r8,r9 / 1400015dd call memcmp   ; len(s) == 8 et copie == B1
```

**Décodage** : `B1` fait 8 octets, donc `len(s)=8` → `8/3 = 2` → `2*2 = 4` → `float 4.0 = 0x40800000` → clé 1 = `00 00 80 40`. (Le crackme stocke aussi la constante `0x40800000` en `[rsp+0x30]`, cohérent.)

```
s = B1 ^ (00 00 80 40)*2
  = 79 61 5f 70 69 64 6f 72 = "ya_pidor"
```

**Contre-vérification des blobs de message** (clé = `s` cyclique) :

| Blob | Octets | `^ "ya_pidor"` |
|---|---|---|
| OK (8 o) `0x022d0e3a`,`0x531b070c` | `3a 0e 2d 02 0c 07 1b 53` | `Correct!` |
| KO (6 o) `0x2eef7257`,`0x2167` | `57 72 ef 2e 67 21` | (garbage si `s` faux) |

Le fait que le blob OK donne exactement `Correct!` confirme `ya_pidor` indépendamment du `memcmp`.

**Pièges** : `strings` ne montre rien (immédiats dans le code) ; le piège est la clé 1 dérivée de la longueur (float), qu'il faut calculer pour la longueur 8 ; l'itération de la clé 1 est faite sur une *copie* de `s`, le XOR final des messages utilise `s` original.

## Vérification

Pas de Wine sur la machine de reverse : `--check` charge le PE d'origine dans **Unicorn**, exécute la vraie `main` (`0x140001290`) et ne stubbe que les appels iostream/CRT/`new`/`memcpy`/`memcmp` (+ IAT). La sortie imprimée vient donc du code d'origine.

| Entrée | Sortie |
|---|---|
| `ya_pidor` | `Correct!` |
| `wrongpass` | octets illisibles (blob KO déchiffré avec une mauvaise clé) |
| `ya_pidoR` | octets illisibles |

Preuve Wine native non faite (Wine absent) ; la logique est vue en statique **et** exécutée par émulation.

## Notes

- Pas d'anti-debug ni de packer ; difficulté débutant XOR.
- Aucune session GDB / x64dbg : reverse 100 % statique + émulation.
