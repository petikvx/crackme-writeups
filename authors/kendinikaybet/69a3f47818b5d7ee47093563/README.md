# kendinikaybet's WhoKnocks ? (`crckme.exe`)

- ORIGIN : [`ORIGIN.yml`](ORIGIN.yml) · [crackmes.one](https://crackmes.one/crackme/69a3f47818b5d7ee47093563)
- Auteur : kendinikaybet · Windows PE64 console (MinGW-w64 GCC 15.2)

| Fichier | Rôle |
|---|---|
| `original/crckme.exe` | binaire d'origine |
| `tools/crckme-solve.py` | keygen (`-q`, `--check` via wine) |

## Réponse

Le pass dépend du username (≤ 16 car.). Exemple :

```
user = petik
pass = bfbKbKfKbKKKKKbK
```

```bash
python3 tools/crckme-solve.py petik --check     # → OK
```

Succès : le programme affiche la phrase `You are the danger ` (suivie d'un espace).

## Premier regard

`strings` : `Enter username:`, `%16s`, `Enter pass:`, `%64s`, `False`, `Debugger detected!` (IsDebuggerPresent). Symboles non strippés : `main`, `cookie_security`, `xor`, `myEncode`, `credential_check` (jamais appelée, leurre).

## Flow (`main` @ 0x140001764)

1. `IsDebuggerPresent` → « Debugger detected! ».
2. `cookie_security(key, flag)` : copie **à l'envers** deux constantes en pile → `key` (16 octets) et `flag` = `"You are the danger "`.
3. `scanf("%16s", user)`, `scanf("%64s", pass)`.
4. `xor(out, key, user, 16)` ; `myEncode(enc, out, strlen(out))` ; `strcmp(enc, pass)`.
5. Égal → `printf("%s ", flag)` ; sinon `False` et on reboucle.

## Comment on trouve

- `objdump -d -M intel original/crckme.exe` : tout est lisible, les symboles MinGW sont conservés.
- `cookie_security` @ 0x140001490 : les immediates `0x581a584559525200 / 0x201b084c5f7f3206` (LE) inversés donnent `key = 20 1b 08 4c 5f 7f 32 06 58 1a 58 45 59 52 52 00` (le dernier octet est 0). Les immediates `0x64616e6765722000 …` inversés donnent le texte du flag.
- `xor` @ 0x140001573 : `out[i] = key[i] ^ user[i % (strlen(user)+1)]` — le modulo est `strlen+1`, donc le NUL du username est utilisé comme octet de clé.
- `myEncode` @ 0x140001608 : pour chaque octet `c` de `out` (jusqu'au premier 0, car `strlen`) :
  - `c & 1` → `'K'` ; sinon `c % 3 != 0` (le `mul 0xab; shr 9` est la division par 3) → `'b'` ; sinon `c & 3 != 0` → `'f'` ; sinon `'V'`.
- Le pass attendu est donc entièrement déterminé par le username : le solveur rejoue ces trois étapes.

## Vérification

- `python3 tools/crckme-solve.py petik --check` → `OK` ; `kendin` → `KffbfKbKKbVbKbKK` → `OK` (wine64 sous xvfb).
- KO : `petik` / `KKKK` → `False`.

## Notes

- Pas de GDB ni de debug live : reverse 100 % statique + preuve wine.
- `credential_check` ("deadpeople" / "start:me!") n'est jamais appelée ; les `cmp` bizarres après `strcmp` sont du code mort qui ne mène qu'à `False`.
