# ALittlePatate's ShouldBeNormal

| | |
|---|---|
| **ID** | [`6a74ea7f05a9e80a907242b9`](https://crackmes.one/crackme/6a74ea7f05a9e80a907242b9) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Page** | https://crackmes.one/crackme/6a74ea7f05a9e80a907242b9 |
| **Auteur** | ALittlePatate (local : `alittlepatate`) |
| **Plateforme** | Linux x86-64, ELF dynamique (non exécutable dans l'archive : `chmod +x` sur une copie) |
| **SHA-256** | `189ccd87ccc10daa98ee3f695a9b11aa458cf3e123df402a93d2dce3cfdebcdc` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/ShouldBeNormal` | binaire d'origine (jamais modifié) |
| `tools/shouldbenormal-solve.py` | solveur (meet-in-the-middle) + `--check` |
| `tools/shouldbenormal-recon-unicorn.py` | recon : émulation unicorn (déchiffrement du stub, trace VM, hash) |

## Réponse

Pas de user : le crackme prend un **password en argv[1]** (11 caractères).

| Password | Sortie |
|---|---|
| **`aabcrakmoaj`** | `good job!` |

```bash
python3 -I tools/shouldbenormal-solve.py          # password = aabcrakmoaj
python3 -I tools/shouldbenormal-solve.py -q       # aabcrakmoaj
python3 -I tools/shouldbenormal-solve.py --check aabcrakmoaj   # OK
```

Il y a des milliers de solutions (le hash n'est que sur 32 bits) ; le solveur en
renvoie une, déterministe, en minuscules.

## Premier regard

```text
$ file original/ShouldBeNormal
ELF 64-bit LSB executable, x86-64, dynamically linked, not stripped
$ cp original/ShouldBeNormal /tmp/x && chmod +x /tmp/x
$ /tmp/x          -> usage: ./ShouldBeNormal password
$ /tmp/x abc      -> bad password.
```

- Imports : seulement `puts`, `strlen`, `__fprintf_chk`.
- Sections : un `.text` de 0x1b0 octets, et une section **`.patate`** (0x405000, RWX,
  0x60468 octets) qui contient tout le vrai code. Entry point = `0x424ae0`, dans `.patate`.
- `main` (`0x4011df`) n'est qu'un `jmp 0x41515d` vers une zone **à zéro dans le fichier** :
  le code est déchiffré au démarrage par le stub d'entrée. `objdump` statique est donc
  inutile sur `main` (octets junk `eb 02 cc cc`, `jcc` opaques, `push/pop` bidons partout).
- Les chaînes en `.rodata` (0x402000) sont chiffrées (pas de `good job!` dans `strings`).
- Pas d'IDA/GDB dans cette session : analyse par **émulation unicorn** + capstone
  (`tools/shouldbenormal-recon-unicorn.py`), preuve finale sur le binaire natif.

## Flow

1. Le stub d'entrée (`0x424ae0`, ~3,87 M d'instructions) déchiffre `.patate`, fait 2×
   `open("/proc/self/status")` + `read` + `close` (anti-debug type `TracerPid`), puis
   appelle `__libc_start_main(main=0x4011df)`.
2. `main` démarre une **mini-VM** (bytecode en `0x414fff…`, registres VM à `[r13+8*i]`,
   pile VM `r4`, dispatcher en `0x406291` : chaîne de `cmp al, imm` avec opcodes
   mélangés, préfixe `0xb7` = nop, bytecode déchiffré à la volée).
3. La VM fait `strlen(argv[1])` et compare à `0xb`, lit le password octet par octet,
   le hash, puis compare à `0x7c7652d1`, et `puts` « good job! » ou « bad password. ».

## Comment on trouve

**Ancrage.** Le code utile n'est pas lisible statiquement, donc : émuler depuis l'entry
`0x424ae0` avec unicorn (hooks `puts`/`strlen` en GOT, `__libc_start_main` redirigé
vers `main`, syscalls `open/read/close` simulés avec un `/proc/self/status` factice).
Le stub se déchiffre tout seul et on arrive à `main` après 3 870 817 instructions.

**Longueur.** Hooker les lectures du buffer password : pour une longueur ≠ 11 la VM ne
lit **aucun** octet du password (même trace, même sortie) ; pour 11 caractères elle en
lit 12 (11 + le NUL de fin). Un hook sur le `cmp rax, rdx` du handler `0x40fc99`
(`cmp` 64 bits de la VM) montre `0xb == 0xb` : `strlen(argv[1]) == 11`.

**Comparaison finale.** Un second hook sur le `cmp eax, edx` du handler `0x40f6ef`
(`cmp reg32, imm32`, en `0x40f768`) donne `eax = hash(password)` et
`edx = 0x7c7652d1` (la constante). Exemple : `aaaaaaaaaaa` → `0x357946c7`.

**Décodage du hash.** On logge les registres VM (`[r13 + 8*i]`) à chaque dispatch,
et on regarde les différences d'un dispatch au suivant sur une itération de la
boucle (bytecode en `0x41508b…0x4150f2`, `jcc` retour `4f 01 99 ff ff ff`) :

```text
init : r2 = 0xc0015147 ; r2 += 0x7ec6        -> h = 0xc001d00d
a5 03 01        r3 += 1                      (pointeur sur le password)
0f 0b 00        r11 = r0                     (r0 = c, octet courant)
4a 00 02        r0 |= r2                     (c | h)
a3 0b 02        r11 &= r2                    (c & h)
76 00 0b        r0 -= r11                    ((c|h)-(c&h) == c ^ h : XOR obfusqué)
c7 00 00 3b9f5d04  r0 *= 0x045d9f3b          (imul eax, imm32)
db 00 07        rol32 r0, 7
bd 02 00 ff 01 5c b8 23 01    r2 = r0 + 0x0123b85c
bd 02 02 ff 01 0b 8d ff ff    r2 += 0xffff8d0b   (= -0x72f5)  -> total +0x01234567
cf 00 03 ...    r0 = byte [r3]               (octet suivant) ; a4 00 00 / 4f : boucle tant que r0 != 0
```

D'où le prédicat consolidé :

```text
h = 0xc001d00d
pour chaque octet c du password (sans le NUL) :
    h = rol32((c ^ h) * 0x045d9f3b, 7) + 0x01234567   (mod 2^32)
OK  <=>  strlen == 11  et  h == 0x7c7652d1
```

Validation du modèle contre l'émulation du binaire : `aaaaaaaaaaa → 0x357946c7`,
`abcdefghijk → 0x266b0a0b` (les deux concordent). Piège : l'état initial **n'est pas** la
longueur (`r2 = 0xb` au moment de la lecture n'est que la valeur avant l'init de la boucle) ;
c'est `0xc001d00d`, trouvé dans les diffs de registres.

**Inversion.** Chaque étape est bijective :
`h_prev = (ror32(h - 0x01234567, 7) * K⁻¹) ^ c` (K impair, `K⁻¹ = pow(K,-1,2^32)`).
Mais on ne peut pas simplement fixer 10 caractères et déduire le dernier : `c` doit
tenir sur un octet, ce qui impose 24 bits de poids fort identiques (essai naïf = boucle
sans fin). Le solveur fait donc un **meet-in-the-middle** sur `a-z` : 5 caractères en avant
depuis `h0` (26⁵ = 11,8 M états), 5 caractères en arrière depuis la cible, 1 caractère
au milieu ; ~1,7 s avec numpy. Résultat : `aabcrakmoaj`.

Exemple de chaîne (début) : `h0 = 0xc001d00d`, `c = 'a' (0x61)` → `c^h = 0xc001d06c`
→ `*K` → `rol 7` = `0x0d0e7264` → `+0x1234567` = `0x0e31b7cb`, etc.

## Vérification

Binaire natif (copie dans `/tmp`, `original/` intact, SHA-256 inchangé) :

```text
$ ./x aabcrakmoaj    -> good job!      (rc=0)
$ ./x aabcrakmoajz   -> bad password.  (rc=1)   # longueur 12
$ ./x aabcrakmoab    -> bad password.  (rc=1)   # même longueur, mauvais hash
$ ./x abc            -> bad password.  (rc=1)
```

## Notes

- Pas de GDB (non installé) : aucune section « Debug GDB » ; la dynamique vient d'unicorn.
- Dans l'émulation, le `puts` final affiche des octets chiffrés (le message n'est pas
  correctement déchiffré hors environnement réel) : ne pas se fier à la sortie émulée,
  seule la comparaison `hash == 0x7c7652d1` a été utilisée, puis confirmée en natif.
- Ce n'est pas un simple `strcmp` : aucun password en clair dans le binaire.
