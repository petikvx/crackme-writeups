# cuteprincess's kernix!

- Page : https://crackmes.one/crackme/69eac2a53fba64e45dcea8a1
- Binaire : `original/kernix.exe` (PE32+ MinGW, console, anti-debug + chaînes XOR)
- Statut : **solved** — keygen `tools/solve.py` (le mot de passe dépend de la `session` affichée)

## Solution

```
$ python3 tools/solve.py --run
session 99B7C83C -> 1906294D47073FC435F47FA1CBFCE1A9
Congrats!!! You solved the kernix crackme. GG
```

## Analyse (main @ 0x1400037a0)

1. `session = f(GetTickCount/PID/…)` (0x140003710), affichée en `%08X`, puis `fgets` du mot de passe.
2. Leurres : `0x140003240` (strcmp avec `SUPER_SECRET_KEY_123`, la chaîne visible `SUPER_SECRET_KEY` + 5 octets XOR), `0x140003360`, `0x1400033b0` (FNV-1a == 0x77b6be6a) : résultats ignorés.
3. `0x140003d40` déchiffre 32 hex depuis 0x14000e6a0 (`b ^ (5+5i) ^ 13i ^ 4i ^ 0xbd`) → digest 16 octets.
4. `0x140003500(input, digest, 16, session)` : `crc = CRC32(code[0x140003500..+0x200])` (auto-intégrité, 0x140002150), puis

```c
o[0] = rol8(d[0] ^ s[0] ^ k[0], 3);
for (i = 1; i < 16; i++)
    o[i] = rol8(s[i&3] ^ d[i] ^ k[(3*i)&3], (i&1) + 3) + 0x11*i;
// s = session (LE), k = crc (LE) ; mot de passe = hex MAJUSCULE de o (32 car.)
```

5. Égalité → `Congrats!!!`. Patcher la routine change le CRC donc la clé (`nice try patchin…`).

Vérifié sous wine : le solveur lit la session sur stdout et envoie la clé → `Congrats!!!`.
