# DonCris's Insane Crackme - The Chaos VM

| | |
|---|---|
| **ID** | [`6954b824bd71826ef5ecb01d`](https://crackmes.one/crackme/6954b824bd71826ef5ecb01d) |
| **Auteur (site)** | DonCris |
| **Auteur (local)** | doncris |
| **SHA-256** | `8e55d60665c45798e5b7e347b746716406729ae80ceb82fad703d37d984cfe23` |
| **Plateforme** | Windows, .NET 4 (C#, 8 Ko) |
| **Difficulté** | 3.5 |

## Origine

- Page : https://crackmes.one/crackme/6954b824bd71826ef5ecb01d
- ZIP password : `crackmes.one`

Voir [`ORIGIN.yml`](ORIGIN.yml).

## Analyse (ilspycmd)

- Argument : bytecode en hex séparé par des virgules ; succès si la sortie de la VM vaut `SUCCESS_VM_1337`.
- `InitVM` : liste 0..255 mélangée (Fisher-Yates) avec `new Random(322420463)` ;
  les 10 premiers octets sont mappés sur `NOP, PUSH_IMM, POP, ADD, SUB, XOR, OUT, DUP, SWAP, EXIT`, le reste = NOP.
- VM à pile d'octets : `PUSH_IMM b`, `OUT` = append `(char)pop()`, `EXIT` = retourne la chaîne.

Opcodes réels (Random .NET legacy, réimplémenté en Python) :
`PUSH_IMM=F9, OUT=7B, EXIT=D6` (NOP=23, POP=5D, ADD=39, SUB=FA, XOR=93, DUP=04, SWAP=29).

## Solution

```
InsaneCrackme.exe F9,53,7B,F9,55,7B,F9,43,7B,F9,43,7B,F9,45,7B,F9,53,7B,F9,53,7B,F9,5F,7B,F9,56,7B,F9,4D,7B,F9,5F,7B,F9,31,7B,F9,33,7B,F9,33,7B,F9,37,7B,D6
```

→ `[+] CONGRATULATIONS! YOU DEFEATED THE CHAOS VM!` / `FLAG{Vm_0bfusc4t10n_1s_Fun}`

Vérifié sur le binaire d'origine (`dotnet` 8 + runtimeconfig) avec `tools/solve.py`.

## Status

- [x] reverse
- [x] write-up
- [x] solveur
