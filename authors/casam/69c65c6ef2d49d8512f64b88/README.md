# casam's KeyGenMe!

- Page : https://crackmes.one/crackme/69c65c6ef2d49d8512f64b88
- Binaire : `original/KeyGenMe.exe` (PE32+ MSVC C++, console)
- Statut : **solved** — keygen `tools/keygen.py`

## Solution

La clé dépend du nom d'utilisateur Windows (`GetUserNameA`) :

```
$ python3 tools/keygen.py petik
ababacbaabaabbaabaaa
$ python3 tools/keygen.py box     # utilisateur wine de la box
ccbcaacbaacccabbcaccac
Enter Your Identify Key:Good Job Brou!
```

## Analyse

1. `GetUserNameA` → `std::string user`.
2. 0x140002de0 : SHA-256 de `user` (0x1400037f0), formaté en hex minuscule via `ostringstream` (`hex`, `setw(2)`, `setfill('0')`).
   Le digest est visible en mémoire (dump `/proc/<pid>/mem` sous wine) : `26f8567f…88ff4ae` = SHA-256("box").
3. Pour chaque caractère `c` du hex : chiffre (`isdigit`) ignoré ; lettre → `std::to_string((c-'a')/2)` (0x140002270), chaque caractère de ce résultat `+0x31` ajouté à la clé (`a-b→a`, `c-d→b`, `e-f→c`).
4. Saisie comparée à la clé (taille + `memcmp`) : `Good Job Brou!` sinon `Wrong Key!` et nouvelle saisie.

Vérifié sous wine avec les utilisateurs `box`, `petik` et `alice` (`USER=…`).
