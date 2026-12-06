# Ploxied's Silent Lock

- Page : https://crackmes.one/crackme/69ab07567b3cc38c80464e59
- Binaire : `original/crackme.exe` (PE32+ MinGW C++, ~1 Mo, strippé)
- Statut : **solved** — mot de passe `PWD!!^-12345-!XD`

## Solution

```
[>] Enter the password: PWD!!^-12345-!XD
[+] Congrats, you solved me!
```

Vérification : `python3 tools/solve.py` (lance le binaire sous wine).

## Analyse

- Anti-debug : `IsDebuggerPresent` / `OutputDebugStringA` → `ud2` si débogueur.
- La fonction de score (0x1400017c0) branche sur la longueur de l'entrée :
  - 8 → compare à `Pass1234` (leurre, construit en `movabs`) ;
  - 27 → XOR avec `This1st00easyineedh4rders!` (leurre) ;
  - 16 → XOR avec la clé de `.rdata:0x1400cd050` = `PWD!!^-12345-!XD`, puis somme SSE `((b^k)+c_i) ^ 4i`, `score = 3*sum ^ 0x55`.
- L'appelant (0x1400c579f) recalcule la même somme vectorisée à partir de la clé 0x1400cd050 (entrée = clé, XOR nul) et compare : seule l'entrée `PWD!!^-12345-!XD` donne le score attendu.
