# skyeiscool's Crackme hard

- Page : https://crackmes.one/crackme/69cf25d0ddd6176826ae8b91
- Binaire : `original/crackme.exe` (PE32+ MSVC C++, console, « CRACKME TIER 5 »)
- Statut : **solved** — solveur `tools/solve.py` (clé exemple `aaaaJaaah7`)

## Solution

```
$ python3 tools/solve.py
aaaaJaaah7
Enter key: aaaaJaaah7
ACCESS GRANTED
```

## Analyse (main @ 0x1400018a0)

1. `system("cls")`, bannière, `getline(cin, key)` ; chaîne vide → `Input cannot be empty.` + `Sleep(800)`.
2. `IsDebuggerPresent` → `Debugger detected`.
3. `len(key) == 10`, puis :

```c
int h = 0;
for (int i = 0; i < 10; i++)
    h = (h ^ ((signed char)key[i] << (i % 3))) + 11 * i;   // i%3 via imul 0x55555556
return h == 0x539;   // 1337
```

4. Pas de nom d'utilisateur : la valeur `h` reste petite, donc beaucoup de préfixes (dont `petik…`) n'atteignent pas 1337.
   Le solveur fait une recherche par programmation dynamique sur les valeurs atteignables de `h` (alphanumérique, puis ASCII imprimable).

Vérifié sous wine (pty via `script`) : `aaaaJaaah7` → `ACCESS GRANTED`, `aaaaJaaah8` → `ACCESS DENIED`.
