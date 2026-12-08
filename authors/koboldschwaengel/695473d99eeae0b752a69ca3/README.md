# koboldschwaengel's weird but easy

| | |
|---|---|
| **ID** | [`695473d99eeae0b752a69ca3`](https://crackmes.one/crackme/695473d99eeae0b752a69ca3) |
| **Auteur (site)** | koboldschwaengel |
| **Auteur (local)** | koboldschwaengel |
| **SHA-256** | `3efee23101c16caa5fb5374fdb68153ff89495f70626443f5e7e672f460a2119` |
| **Plateforme** | Windows x64, console C++ MSVC (13 Ko) |
| **Difficulté** | 3.5 |

## Origine

- Page : https://crackmes.one/crackme/695473d99eeae0b752a69ca3
- ZIP password : `crackmes.one`

Voir [`ORIGIN.yml`](ORIGIN.yml).

## Analyse (main @ 0x140001000)

1. Copie `"correct pass!"` (.rdata 0x1400032f0) dans un buffer **sur la pile** (`[rsp+0x30]`).
2. `fgets(buf, 0x20, stdin)`, retire le `\n`.
3. `GetCurrentThreadStackLimits(&low, &high)` puis
   `ptr = low + 0xFF000 + Σ (signed char) buf[i]`.
4. `cout << (char*)ptr << endl; cout << (void*)stackbuf << endl;`

Donc "correct pass!" s'affiche ssi `Σ octets == &stackbuf - (low + 0xFF000)`
(exactement le hint 2). Pas de comparaison : le programme imprime la chaîne
pointée. La somme dépend de la pile du thread → **keygen**.

Sous Wine : `&stackbuf = 0x7FFFFE1FFEF0`, `low = 0x7FFFFE100000` → somme **0xEF0 = 3824**.

## Solution

```
$ python3 tools/solve.py            # |||||||||||{{{{{{{{{{{{{{{{{{{{  (Σ=3824)
$ python3 tools/solve.py | wine easy_crackme.exe
Enter the Password:
correct pass!
00007FFFFE1FFEF0
```

Sur un Windows natif : lancer une fois, lire l'adresse affichée (2e ligne),
puis `tools/solve.py <adresse> [stack_low]` (low = base de la réservation pile, 1 Mo).
Autre exemple Wine : `~` ×30 + `,` (Σ = 30·126 + 44 = 3824).

## Status

- [x] reverse
- [x] write-up
- [x] solveur (vérifié sous Wine contre le binaire d'origine)
