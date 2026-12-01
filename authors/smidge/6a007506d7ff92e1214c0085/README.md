# Smidge's crackme

| | |
|---|---|
| **ID** | [`6a007506d7ff92e1214c0085`](https://crackmes.one/crackme/6a007506d7ff92e1214c0085) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Smidge (`smidge`) |
| **Plateforme** | Windows PE32+ x86-64, console, C++ (MinGW-w64 GCC 15.2, strippé) |
| **SHA-256** | `99671e81c735319f6c5afa6816892a37293c8c1f314d63aa516e97e222311260` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/crackme.exe` | binaire d'origine (non modifié) |
| `tools/smidge-solve.py` | keygen + `--check` (lance le binaire sous Wine) |
| `tools/smidge-emu-gen.py` | émulation unicorn des fonctions RNG du binaire (preuve de `gen`) |

## Réponse

`password = user + gen + reverse(user)` avec `gen = XhbIUNFEZj` (constant).

| user | password |
|---|---|
| `petik` | `petikXhbIUNFEZjkitep` |

```bash
python3 tools/smidge-solve.py                 # user=petik
python3 tools/smidge-solve.py -q --user petik # password seul
python3 tools/smidge-solve.py --check original/crackme.exe   # preuve sous Wine
```

## Premier regard

- `file` : PE32+ console x86-64, 1 Mo (libstdc++ statique) ; `strings` ne montre **aucun** message du crackme.
- Les textes (« Input user: », « Access denied »…) sont construits **caractère par caractère** : chaque `cout << c` lit `*(char*)(table + idx)` où `table` (pointeur en `0x1400d3038`) → `.data` `0x1400d3000` :
  `qMaZxBnYpDkRuHcJwFtLsAeVg iPmXrCyNdKoUfQhTjWlEbSvGzIO:!` (55 octets). C'est ce qui masque les strings.
- Sous Wine : `Input user: ` / `Input password: ` puis `Access denied` ou `Congrats / Welcome in !`.

## Flow

`main` = `0x140001a1a` (desassemblage `objdump -d -M intel`) :

1. `call [IsDebuggerPresent]` → si ≠ 0 : message « Debugger detected » et sortie (sous Wine : 0, on saute).
2. `mt19937 gen(0x43)` ; `uniform_int_distribution<int> dist(0, 0x35)` ; 10 fois : `gen_str.push_back(table[dist(gen)])`.
3. `cin >> user`, puis `cin >> pw` (`operator>>` string, donc sans espaces).
4. `rev = user ; std::reverse(rev)`.
5. `expected = (user + gen_str) + rev` ; `expected == pw` → `0x140001490` (succès) sinon `0x1400016e9` (échec).

## Comment on trouve

- **Ancrage** : entry `0x140001440` → `0x140001020` ; `main` repérée par le seul `call [IsDebuggerPresent]` (`0x140001a37`) et les deux feuilles `0x140001490` / `0x1400016e9`. Décodage des messages : `idx = add rax,N` après `mov rax,[0x1400d3038]` → `table[N]` (ex. succès = `Congrats` / `Welcome in !`).
- **Génération** (`0x140001c32`–`0x140001cd3`) :
  ```asm
  mov DWORD PTR [rbp+0xa48],0x43      ; seed = 67
  call 0x1400b5730                    ; mt19937(seed)  (init 0x6c078965, twist 0x9908b0df, standard)
  mov r8d,0x35 ; mov edx,0 ; call 0x1400b58e0   ; dist(0,53)
  ... movzx eax,BYTE PTR [rax+rdx]    ; table[dist(gen)] avec table=0x1400d3000
  call 0x1400be0f0                    ; push_back
  ```
  `0x1400b5860` = tirage borné « Lemire » libstdc++ (`product = urng()*54 ; low=(u32)product ; if low<54 {thr=-54%54 ; …} ; return product>>32`).
- **Comparaison** (`0x140001ff9`–`0x140002089`) : copie de `user` (`0x1400bd690`), `0x1400cced0` → boucle de swap `first++ / last--` = `std::reverse` ; `0x1400cebb0` = `operator+(user, gen)` ; `0x1400cea90` = `+ rev` ; `0x1400ce310` = `operator==(expected, pw)`.
- **Décodage de gen** : les sorties mt19937(67) sont 2344414019, 3227341621, … ; `×54 >> 32` → indices 29, 40, 46, 51, 37, 33, 17, 45, 3, 42 → `X h b I U N F E Z j`. Contrôle indépendant : émulation (unicorn) des vraies fonctions `0x1400b5730`/`0x1400b58e0`/`0x1400b5910` (`tools/smidge-emu-gen.py`) → `XhbIUNFEZj`.
- **Assemblage** pour `petik` : `petik` + `XhbIUNFEZj` + `kitep` = `petikXhbIUNFEZjkitep`.
- **Piège rencontré** : première version du solveur avec une table recopiée à la main (espace parasite après `C`) → `XQEzoyFlZT` faux, `Access denied` ; vérifié en relisant la table dans le fichier (offset `0xd1e00`).

Pas de GDB : analyse statique (`objdump`) + émulation unicorn + Wine.

## Vérification

```text
$ python3 tools/smidge-solve.py --check original/crackme.exe
user='petik' password='petikXhbIUNFEZjkitep'
Input user: Input password: Congrats
Welcome in !
Press any key to continue...

$ printf 'petik\npetikXhbIUNFEZjkitepX\n' | wine64 original/crackme.exe     # KO
Input user: Input password: Access denied
Try again later
```

## Notes

- Le « gen » ne dépend pas de l'utilisateur : le keygen n'est que `user + const + reverse(user)`.
- `cin >>` coupe sur les espaces : un user avec espace ne peut pas marcher.
- Anti-debug trivial (`IsDebuggerPresent`) ; non rencontré sous Wine.
