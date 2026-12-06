# victormeloasm's Froggy CracMe

- Page : https://crackmes.one/crackme/697fb4aae04ca145cd9d13ce
- Binaire : `original/froggy_crackme` (ELF64 PIE strippé, clang 20, C++)
- Statut : **solved** — keygen (`tools/keygen.py`, z3)

## Solution

```
Name / Handle: petik
Serial: f4797739-da3dca7d-42fd1841-525de4a3
[+] The Swamp Gate opens.
    Welcome, petik. Froggy approves.
```

Keygen : `python3 tools/keygen.py <nom>` (vérifié sur `petik`, `alice`, `Bob Smith`, `x`).

## Analyse

1. **Anti-debug** : lecture de `/proc/self/status`, test de `TracerPid:` (chaîne reconstruite par constantes XOR).
2. **Entrées** : nom non vide ; serial de 35 caractères `XXXXXXXX-XXXXXXXX-XXXXXXXX-XXXXXXXX` (4 groupes hex de 8).
   `S1 = g0<<32 | g1`, `S2 = g2<<32 | g3`.
3. **Hachage du nom** : FNV-1a 64 bits (prime `0x100000001b3`, graine `0x14650fb0739d0383`) :
   - `A = fnv(nom) ^ 0xa3b1957c4d2e1901`
   - `B = fnv(reverse(nom)) ^ 0xc0d0e0f112233445` (inversion SSE/pshufb du std::string).
4. **Mélange final** (0x262b–0x2731), avec `m(x)` = deux étapes xorshift-multiply de splitmix64 (`0x9e3779b185ebca87`, `0xc2b2ae3d27d4eb4f`) et `M(x)=fold32(m(x))` :
   - `fA = (m(A)>>32) ^ S1 ^ m(A)`, `fB = (m(B)>>32) ^ S2 ^ m(B)`
   - `s = 0x1337f00dcafebabe ^ fB`, `D = 0x2ea07040acdb444c ^ fA ^ ((s<<17)^(s>>3))`
   - `x = (s>>5) + (0x56e57f5f77891a00 ^ (fA<<7)) + M(D)`
   - succès si `M(x) == 0xb9229933597558c9`.

Une seule équation 64 bits pour 128 bits de serial : beaucoup de serials valides par nom. Le keygen modélise le mélange en z3 (A, B concrets) et résout pour (S1, S2).
