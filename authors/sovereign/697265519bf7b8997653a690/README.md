# sovereign's Ragnarok

| | |
|---|---|
| **ID** | [`697265519bf7b8997653a690`](https://crackmes.one/crackme/697265519bf7b8997653a690) |
| **Auteur (site)** | sovereign |
| **Auteur (local)** | sovereign |
| **SHA-256** | `058f04395caff1d2cdd4bade1dd3e843e16f4345abd47d7a81e84fc52c8db785` |

## Origine

- Page : https://crackmes.one/crackme/697265519bf7b8997653a690
- Download : https://crackmes.one/download/crackme/697265519bf7b8997653a690
- ZIP password : `crackmes.one`

Voir [`ORIGIN.yml`](ORIGIN.yml).

## Contenu

```
original/   # binaire d'origine
analysis/   # IDA, screenshots
tools/      # solveur, recon
```

## Status

- [x] reverse
- [x] write-up
- [x] solveur (keygen)

## Solution

Keygen : `tools/ragnarok-keygen.py [nom] --check`. Exemple : **`petik` → `0000000000000000-0000000000000000-0000000000000000-13371337565F5266`**.

## Comment on trouve

PE32+ console MSVC C++ (teste sous Wine ; l'entree doit arriver apres les prompts, le binaire vide le tampon console).
La chaine `[Val] Invalid Serial Format. Expected 4 hex chunks.` mene a `validate` (`0x140001e50`) :

1. Le serial (>= 16 caracteres) est decoupe en **4 blocs hex** (separateur = tout caractere non hex, 16 hex max par bloc, `strtoull(...,16)`) → `s0..s3`, copies dans les registres `r5..r8` d'une petite VM.
2. `gen_bytecode` (`0x140001bf0`) : graine = **FNV-1a 32 bits du nom**, puis LCG MSVC `x = x*0x41c64e6d + 0x3039`.
   Constantes `k1..k4 = (x_{2i+1}>>16 & 0x7fff) | (x_{2i+2} & 0x7fff0000)`, puis `c1..c4 = x_{9..12}>>16 & 0x7fff`.
3. VM (`0x140001850`, 12 opcodes via table de saut : 0 halt, 1 `mov r,imm64`, 2 mov, 3 add, 4 sub, 5 xor, 6 mul, 7 push, 8 pop, 9 jmp, 10 jz r0…). Le bytecode genere vaut :
   `r1=(k1^s0)+c1 ; r2=(k2+s1)^c2 ; r3=(k3-s2)+c3 ; r4=(k4^s3)^c4 ; r0=r1+r2+r3+r4`.
   (Si un debogueur est detecte — `IsDebuggerPresent`, PEB, `rdtscp` — le code ajoute `r0 = 0xbadf00d` avant la somme.)
4. Succes si `r0 == 0x13371337cafebabe` (mod 2^64).

Keygen : on fixe `s0=s1=s2=0` et on resout `s3 = (0x13371337cafebabe - r1 - r2 - r3) ^ c4 ^ k4`.
