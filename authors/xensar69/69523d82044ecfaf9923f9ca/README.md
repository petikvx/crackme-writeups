# xEnsar69's Determinism2

| | |
|---|---|
| **ID** | [`69523d82044ecfaf9923f9ca`](https://crackmes.one/crackme/69523d82044ecfaf9923f9ca) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | xEnsar69 (`xensar69`) |
| **Plateforme** | Windows PE64 console (MinGW, `gate.exe`) |
| **SHA-256** | `215500fc552496e76ff93002510691fdadc7b7b405edc1b34cb949b2d0ece7cf` |

| Fichier | Rôle |
|---|---|
| `original/gate.exe` | binaire d'origine (non modifié) |
| `tools/determinism2-solve.py` | keygen nom → mot de passe (`-q`, `--check`) |

## Réponse

Le crackme demande un **nom** puis un **mot de passe** ; le mot de passe dépend du nom.

| Nom | Mot de passe |
|---|---|
| `petik_` | ``_nol@DowwV`Bw{[KPa`` |

`petik` seul est refusé (nom > 5 caractères requis), d'où `petik_`.

```bash
python3 -I tools/determinism2-solve.py --name petik_ [-q] [--check]
```

## Premier regard

- `file` : PE32+ console x86-64 MinGW, stripped. Imports utiles : `fgets`, `strlen`, `strchr`, `putchar`, `srand`, `rand`.
- Les messages ne sont **pas** dans `strings` : ils sont chiffrés dans `.wow` (0x140005000) et affichés caractère par caractère (`putchar(.wow[i] ^ rand())`).
- Sortie : `Guardian: Welcome to an "All-Known" gate! What is your name?` / `...What is your password?` / `You're one of us, welcome!`.

## Flow

La logique est dans la fonction à `0x1400018e7` (appelée depuis `main`, `0x140001361`) :

1. `0x140001710` : `srand(0x31 ^ C)`, `x = rand()`, `srand(x ^ C)` avec `C = 0x3f569420` (dword à `0x140004010`).
2. `0x140001775(a, b)` : pour `i` de `a` à `b`, `putchar(.wow[i] ^ (rand() & 0xff))` : affichage des messages, **chaque octet consomme un `rand()`**.
3. `0x14000174e(n)` : consomme `n` appels à `rand()` (les messages d'erreur ne sont pas affichés ici mais le flux avance).
4. Lecture du nom (`fgets`, 0x20), longueur `L` sans `\n` : doit être `> 5`.
5. Lecture du mot de passe (`fgets`, 0x60), longueur `M` : doit être `> 5`.
6. `0x1400017c3(nom, L)` : « mutile » le nom avec le PRNG.
7. `0x14000183e(nom', L, pwd, M)` : vérifie le mot de passe.

## Comment on trouve

**Ancrage** : `objdump -d -M intel original/gate.exe`, puis lecture de `0x1400018e7` et de ses helpers.

`0x1400017c3` (mutilation du nom) :

```asm
call rand ; and eax,0x1f ; lea n = 2*L + (rand & 0x1f)   ; nombre d'itérations
loop i in [0, n):
    r = rand() & 0xff
    nom[i % L] ^= r                                        ; xor sur place
```

`0x14000183e` (le prédicat) :

```asm
lea eax,[3*L] ; cmp M,eax ; jl fail          ; M >= 3*L
loop i in [0, M):
    q = i / L ; r = i % L
    v = (signed char)nom'[r] >> q            ; sar, signé !
    if ((pwd[i] & 0x3f) != (v & 0x3f)) fail
```

Donc seuls les **6 bits bas** de chaque caractère du mot de passe comptent (beaucoup de solutions) ;
la seule difficulté est de connaître `nom'`, donc l'état du PRNG au moment de `0x1400017c3`.

**Rejouer le PRNG** : `rand`/`srand` de l'ucrt (LCG `s = s*214013 + 2531011`, retour `(s>>16)&0x7fff`). Nombre d'appels avant la mutilation (chemin de succès) :

- 1 `rand()` dans `0x140001710` (puis re-`srand`) ;
- `0x43` (message d'accueil, `0x140001775(0,0x43)`) ;
- `0xd1` (`0x14000174e(0xd1)` après lecture du nom) ;
- `0x159 - 0x114 = 0x45` (invite mot de passe).

Soit `0x43 + 0xd1 + 0x45 = 321` `rand()` après le second `srand`, puis le `rand()` qui fixe `n` et les `n` XOR.

**Assemblage pour `petik_`** (L = 6, M = 18) : on obtient `nom'`, puis pour chaque `i < 18`, `v = (nom'[i%6] >> (i/6)) & 0x3f`, et on choisit `0x40 + v` (ASCII imprimable ; `0x3f` pour `v = 0x3f`) → ``_nol@DowwV`Bw{[KPa``.

**Pièges** : les `rand()` « cachés » dans l'affichage des messages ; `sar` signé (nom ASCII, sans effet ici, mais à respecter) ; l'ordre `srand(0x31^C)` → `rand` → `srand(x^C)`.

## Vérification (wine64 + xvfb, binaire d'origine)

```text
$ python3 -I tools/determinism2-solve.py --check
name=petik_
password=_nol@DowwV`Bw{[KPa
Guardian: Welcome to an "All-Known" gate! What is your name?
You: Guardian: What is your password? I promise i wont tell anyone.
You: Guardian: You're one of us, welcome!
```

KO : même nom avec un mot de passe altéré (1er caractère changé) → `I'm afraid that's wrong answer bud, keep walking.`
Nom `petik` (5 car.) → `Your name is too short`. (Le message wine `syswow64\ntdll.dll` est sans conséquence.)

## Notes

- Pas de GDB ni de debugger live : reverse 100 % statique (objdump) + preuve sous wine64.
- Le mot de passe n'est pas unique (masque `0x3f`) ; le solveur en produit un imprimable.
