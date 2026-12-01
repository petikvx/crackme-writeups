# stackpointer7's sparc_packed_crackme

| | |
|---|---|
| **ID** | [`6b0740b52c7537120cbe8dc2`](https://crackmes.one/crackme/6b0740b52c7537120cbe8dc2) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | stackpointer7 |
| **Plateforme** | ELF 32 bits **SPARC big-endian**, statique, sans section header, 1164 octets |
| **SHA-256** | `34321e34a7de1af41701969496c017aa96836e81a49959179cf248c09ba0e24e` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/sparc_packed_crackme` | binaire d'origine (non modifié) |
| `analysis/inner.elf` | ELF interne dépacké (718 octets) |
| `tools/sparc-unpack.py` | dépackeur RLE (stub → `inner.elf`) |
| `tools/sparc-packed-solve.py` | keygen + `--check` (émulation unicorn de l'original) |

## Réponse

Pas d'utilisateur : un serial de 16 octets lu sur stdin, **contenant des octets non-ASCII** (`0xe1`, `0xe3`).

| Octets (hex) | `e1 54 e3 54 2d 6d 6d 2d 36 3a 3a 3e 2d 78 78 0a` |
|---|---|
| Lisible | `\xe1T\xe3T-mm-6::>-xx\n` |

```bash
python3 tools/sparc-packed-solve.py -q | <exécution SPARC>     # octets bruts
python3 tools/sparc-packed-solve.py --check                     # preuve (émulation)
python3 tools/sparc-packed-solve.py --check --serial-hex <hex>  # autre candidat
```

## Premier regard

```
$ file original/sparc_packed_crackme
ELF 32-bit MSB executable, SPARC, version 1 (SYSV), statically linked, no section header
```

Un seul `PT_LOAD` RWE de 0x1c7 octets à `0x400000`, entrée `0x400054`, alors que le fichier fait 0x48c octets : il y a donc des données **après** le segment. `strings` ne montre que `/proc/self/exe` à `0x1c0` ; en fin de fichier on voit un second `\x7fELF`.

## Flow

1. Le stub ouvre `/proc/self/exe`, le mappe, lit les 8 derniers octets (`size=0x2ce`, `offset=0x2bc`, u32 big-endian).
2. La charge compressée est à `fin - 8 - 0x2bc` (= `0x1c8`), elle est décompressée vers un mmap anonyme.
3. Décompression RLE : l'octet `0xe1` introduit un triplet `e1 N B` = `N` fois `B` ; sinon copie littérale.
4. Le résultat est un ELF complet, recopié à son `p_vaddr` (`0x10000`) en mmap fixe RWX, puis `jmp e_entry` (`0x10054`).
5. L'ELF interne affiche `Enter your serial key: `, lit 16 octets (`read(0, buf, 16)`), vérifie octet par octet, puis affiche `Valid key!` ou `Invalid key!` et fait `exit(0xe1)` dans tous les cas.

## Comment on trouve

**Ancrage.** `file`/`readelf -l` : un seul segment trop petit. `objdump` ne connaît pas SPARC → désassemblage avec Python `capstone` (`CS_ARCH_SPARC`, big-endian) ; l'émulation se fait avec `unicorn`. Pas de qemu ni de gdb-multiarch disponibles ici, donc **pas de section GDB**.

**Stub (`0x400054`).** Les syscalls Linux/SPARC passent par `ta 0x10` avec le numéro dans `%g1` :

```asm
mov 5,%g1   ; open("/proc/self/exe")   (chaîne à 0x1b8)
mov 0x13,%g1; lseek(fd,0,SEEK_END)  -> l1 = taille du fichier
mov 0x47,%g1; mmap(NULL,l1,PROT_READ,MAP_PRIVATE,fd,0) -> l2
add %l1,%l2,%o0 ; sub %o0,8,%o0
ld [%o0],%l3    ; taille décompressée  = 0x2ce
ld [%o0+4],%l4  ; distance de la charge à la fin = 0x2bc
sub %o0,%l4,%l5 ; l5 = début de la charge
```

Boucle de décompression (`0x4000f4`) :

```asm
ldub [%l5+%o0],%o2 ; cmp %o2,0xe1 ; be run
stb  %o2,[%l7+%o1]            ; littéral
run: i0=[o3+1] (compte)  i1=[o3+2] (octet) ; remplit i0 octets ; o0+=3
```

Le script `tools/sparc-unpack.py` refait cette boucle et produit `analysis/inner.elf` (718 octets, en-tête valide, entrée `0x10054`).

**ELF interne, `main` à `0x10094`** (adresses réelles = vaddr `0x10000`). Le buffer de 16 octets est à `%fp-0x30`, l'index `i` à `%fp-0xc` ; pour chaque `i` de 0 à 15 (`c` = octet) :

| `i` | contrainte | asm |
|---|---|---|
| 4, 7, 12 | `c == '-'` (0x2d) | `cmp g1,0x2d` |
| 0, 2 | `c == i ^ 0xe1` → `0xe1`, `0xe3` | `xor g1,0xe1` |
| 1, 3 | `c == 'T'` (0x54) | `cmp g1,0x54` |
| 5, 6 | `c == 'm'` (0x6d) **ou** `0x16` | deux `cmp` |
| 8..11 | `c == (((i-0x539) ^ 0xe1) + i) & 0xff` | `add -0x539 ; xor 0xe1 ; add i` |
| 13..15 | non vérifiés | `bg` direct vers le `i++` |

Les ASCII `'T'`, `'m'`, `'-'` se lisent directement dans les immediates (`0x54`, `0x6d`, `0x2d`). Les valeurs de `i=8..11` : `(8-0x539)&0xff = 0xcf`, `^0xe1 = 0x2e`, `+8 = 0x36 = '6'` ; de même `i=9→':'`, `10→':'`, `11→'>'`.

Assemblage : `e1 'T' e3 'T' '-' 'm' 'm' '-' '6' ':' ':' '>' '-'` + 3 octets libres (`xx\n`). Après la boucle, si on est arrivé jusqu'à `i==16`, le code décale le pointeur du message de 2, met `'V'` à la place du `'I'` de `Invalid` (→ `Valid key!\n`) et l'affiche.

**Pièges.**
- Le serial exige des octets non-ASCII (`0xe1`, `0xe3`) : à envoyer en binaire (`printf '\xe1T\xe3T-mm-6::>-xx\n'`), pas en copier-coller texte.
- `exit(0xe1)` dans les deux cas : seul le message distingue succès et échec.
- `read` de 16 octets : les octets 13..15 sont libres, mais un serial plus court laisse du contenu de pile indéfini à ces positions (sans conséquence ici).
- Le dépack n'utilise pas de compression standard : juste un RLE maison avec `0xe1` comme marqueur (un `0xe1` littéral n'est pas échappable, les données internes n'en contiennent pas).

## Vérification

Pas de qemu-user SPARC disponible : l'**original** est exécuté sous `unicorn` (SPARC32 BE), stub RLE compris, avec les syscalls émulés (`open`, `lseek`, `mmap`, `read`, `write`, `exit`). Contournements nécessaires dans `run()` : `ta` remplacé par `cmp %g0,%g0` (unicorn plante sur les traps et sur un `bcs` sans codes de condition initialisés) et `jmpl` émulé à la main (retl / `jmp %l0`).

```
$ python3 tools/sparc-packed-solve.py --check
sortie : b'Enter your serial key: Valid key!\n' exit 225      -> OK
$ ... --check --serial-hex 41414141414141414141414141414141   -> Invalid key!  (KO)
$ ... --check --serial-hex e154e3542d6d6d2d363a3a3f2d78780a   -> Invalid key!  (KO, i=11 faux)
$ ... --check --serial-hex e154e3542d16162d363a3a3e2d78780a   -> Valid key!    (OK, variante 0x16)
```

Limite : preuve par émulation, pas sur un vrai noyau SPARC.

## Notes

- Le crackme est surtout un exercice de packer + architecture exotique ; le prédicat est une simple suite de comparaisons par position.
- Plusieurs serials valides existent (positions 5/6 : `m` ou `0x16` ; octets 13..15 libres).
