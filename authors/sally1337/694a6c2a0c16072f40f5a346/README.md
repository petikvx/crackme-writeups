# sally1337's Nexus! V2

| | |
|---|---|
| **ID** | [`694a6c2a0c16072f40f5a346`](https://crackmes.one/crackme/694a6c2a0c16072f40f5a346) |
| **Auteur** | sally1337 |
| **Plateforme** | Windows PE64 console (MSVC), difficulté 3.5 |
| **SHA-256** | `18ee4e94385d4b37ea0e290fe82e6ad3f2b5df640fb2e05b63efe3087568bb16` |
| **Solution** | keygen — [`tools/keygen.py`](tools/keygen.py) |

ZIP password : `crackmes.one` · voir [`ORIGIN.yml`](ORIGIN.yml).

## Comportement

Demande un `username` puis une licence `XXXXXXXX-XXXXXXXX-XXXXXXXX-XXXXXXXX` (lue avec `sscanf("%X-%X-%X-%X")`).
Des checks anti-debug (9 couches) affichent des avertissements, mais n'interviennent pas dans le calcul de la clé.
Un faux chemin (« The real success message uses a different algorithm ») s'affiche si seuls quelques mots correspondent (comparaison avec `w2 ^ 0xdeadbeef`).

## Algorithme (`sub_1400017E0`)

1. **Hash 64 bits du nom** : `h = 0xfedcba9876543210`, puis pour chaque octet `c` :
   `x = rol64(h,7) ^ c ; x = (x<<11 ^ x>>53) + 0x9e3779b97f4a7c15 ; x ^= x>>33 ; h = x*0x85ebca6b ^ x>>32`.
2. `h ^= 0xdeadbeefcafebabe` → `lo`/`hi` ; 4 mots `w = ror(ror(v ^ a, 19) ^ b, 25)` avec (lo,'s','o'), (hi,'o','m'), (lo,'a','k'), (hi,'A','e').
3. **`sub_140001A50`** : chaque mot passe 20 tours `x = (ror(x,31) ^ c) + 0x9e3779b9 ; x ^= x>>16`, avec `c` pris dans `"somerandomkeydatazzz"`.
4. **S-box** : `S[i] = ((i ^ T[i & 31]) * 0x89) & 0xff`, où `T = "somerandomkeydatazzzzzzzAMOTHERK"`, appliquée octet par octet.
5. Mélange final (`D(x) = x*0xdeadbeef`) :
   - `k0 = ((w3<<16 ^ D(w1) ^ w0) + 0x730000) ^ 0xaa`
   - `k1 = ((w0<<16 ^ D(w2) ^ w1) + 0x6f0000) ^ 0xee`
   - `k2 = ((w1<<16 ^ D(w3) ^ w2) + 0x610000) ^ 0x22`
   - `k3 = ((w2<<16 ^ D(w0) ^ w3) + 0x410000) ^ 0x66`

Succès si les 4 mots sont égaux à la saisie (et que le XOR cumulé vaut 0).

## Solution

```
$ python3 tools/keygen.py petik
471D53D5-82E3C29D-69EC841F-F0E21E17
```

Vérifié sous Wine contre `original/nexusv2.exe` → `LICENSE VALIDATION SUCCESSFUL!` / `CTF Challenge solved successfully!`.

## Status

- [x] reverse
- [x] write-up
- [x] solveur
