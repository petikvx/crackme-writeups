# Lacks's Ultimate Ultimate Boss Crackme

| | |
|---|---|
| **ID** | [`6a526f062c3088f968e13447`](https://crackmes.one/crackme/6a526f062c3088f968e13447) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Lacks |
| **Plateforme** | Windows PE64 console (MSVC, C++), anti-debug |
| **SHA-256** | `430f24c70305ae53e396d586c9f9b5d5aa7bb41cb504252d86fe086758066b1d` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/UltimateRealBoss.exe` | binaire d'origine (non modifié) |
| `tools/lacks-solve.py` | keygen (+ `--check` : émulation Unicorn de la vraie fonction de validation) |

## Réponse

Le programme demande un **nom** (un seul mot) puis **152 entiers** non signés.

| Nom | Premières valeurs |
|---|---|
| `petik` | `16771`, `21302`, `16645`, … (152 valeurs) |

```bash
python3 tools/lacks-solve.py --user petik      # nom + 152 lignes à coller
python3 tools/lacks-solve.py -q                # 152 lignes seulement
python3 tools/lacks-solve.py --check           # valide via le code réel du .exe
```

## Premier regard

- PE32+ console, MSVC 14.x, imports `MSVCP140` (`cin`/`cout`), `IsDebuggerPresent`, `CheckRemoteDebuggerPresent`, `GetThreadContext`, `GetTickCount64`, `Sleep`.
- `strings` ne donne **aucun** message : les textes sont des `std::string` reconstruits octet par octet avec `xor r9b, 0x4f` (boucle à `0x140001fe7`, `0x140002164`, …) depuis des vecteurs en `.data`.

## Flow

`main` (`0x1400020e0`) :

1. affiche une bannière (XOR `0x4f`) ;
2. anti-debug : `0x140001870`, `IsDebuggerPresent`, `PEB.BeingDebugged` (`gs:[0x60]+2`), `NtGlobalFlag` (`[peb+0xbc] & 0x70`), `CheckRemoteDebuggerPresent`, DR0-DR3 via `GetThreadContext`, octet `0xCC` au début du validateur (`0x140001d50`), `0x140001a90` → sinon branche vers `0x140002c9f` (échec) ;
3. `cin >> nom` (`0x140002ef0` = `operator>>(istream&, string&)`, donc **un mot**, sans espace) ;
4. boucle de 152 (`0x98`) invites : `cin >> unsigned` dans un `vector<uint32_t>` de `0x260` octets ; erreur de lecture → message d'échec ;
5. `GetTickCount64` avant/après le validateur : si > 500 ms (`0x1f4`) → échec (anti-pas-à-pas) ;
6. validateur `0x140001d50(nom, vecteur)` puis message OK/KO.

## Comment on trouve

**Ancrage** : `objdump -d -M intel original/UltimateRealBoss.exe`, appel `call 0x140001d50` à `0x140002668` (rcx = nom, rdx = vecteur).

Le validateur est une **machine à états aplatie** (control-flow flattening) : `r8d` = état, octet de l'état en `0x140001f2c` (table de 7 entrées `00..06`, tout le reste → `8`), puis table de sauts de dwords en `0x140001f08` (`0x1d97, 0x1dba, 0x1e89, 0x1ea1, 0x1eac, 0x1ec2, 0x1ef8, 0x1efb`). L'état `99` (`r14d`) tombe sur l'entrée 8 = retour `false`.

| État | VA | Rôle |
|---|---|---|
| 0 | `0x140001d97` | `nom.size() != 0` et `vector.size()*4 == 0x260` (152 éléments) |
| 1 | `0x140001dba` | `r10d = Σ (signed char) nom[i]` (boucle SSE `punpcklbw/psrad 0x18` = extension de signe) |
| 2 | `0x140001e89` | `a[0] == r10d * 0x1f` (`imul ecx,r10d,0x1f`) |
| 3 | `0x140001ea1` | `ebx = 1` |
| 4 | `0x140001eac` | `ebx >= 0x98 ? état 6 : état 5` |
| 5 | `0x140001ec2` | `a[i] == ((i + 0x1337) ^ a[i-1]) + i*0x7b`, puis `i++` |
| 6 | `0x140001ef8` | succès (`dil = 1`) |

```asm
lea  r9d,[rbx+0x1337]        ; i + 0x1337
imul ecx,ebx,0x7b            ; 123*i
xor  r9d,[rdx+r8*4-4]        ; ^ a[i-1]
add  r9d,ecx                 ; + 123*i
cmp  [rdx+r8*4],r9d          ; == a[i]
```

**Assemblage** pour `petik` : `112+101+116+105+107 = 541`, `a[0] = 541*31 = 16771` ; `a[1] = ((1+0x1337)^16771) + 123 = 21302` ; `a[2] = ((2+0x1337)^21302)+246 = 16645` ; etc. jusqu'à `a[151]` (arithmétique mod 2³²).

**Pièges** : aucune chaîne en clair (XOR `0x4f`) ; contrôle de flot aplati ; les anti-debug doivent être évités (pas de debugger, pas de pas-à-pas : limite 500 ms) ; le nom ne peut pas contenir d'espace.

## Vérification

Pas de Wine / IDA / x64dbg dans l'environnement de résolution : **le binaire n'a pas été lancé en live**. Preuve faite par émulation Unicorn du **vrai code** de `0x140001d50` mappé depuis `original/UltimateRealBoss.exe` (nom en `std::string` SSO + `vector<uint32_t>` forgés) :

```text
$ python3 tools/lacks-solve.py --check
check(valide)=1  check(a[77]^1)=0
```

Cas OK (`petik` → 152 valeurs générées) et KO (un seul bit modifié en `a[77]`) conformes. Le test live (`xvfb-run -a wine original/UltimateRealBoss.exe`, coller le nom puis les 152 lignes) reste à faire.

## Notes

- Même famille que *Ultimate Boss Level* (`sum*31` en `a[0]`) mais avec chaînage `a[i]` dépendant de `a[i-1]`.
- Aucun GDB utilisé.
