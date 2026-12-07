# SirWardrake — KeygenMe_3_SWD

| | |
|---|---|
| **ID** | [`69fa884dd7ff92e1214c0024`](https://crackmes.one/crackme/69fa884dd7ff92e1214c0024) |
| **Plateforme** | Windows PE64 console (C++ MSVC) |
| **Difficulté** | 4.0 |
| **Statut** | solved |

## Réponse (keygen)

Exemple avec `petik` :

```
Username: petik
Secret code: 0ILN-02QP7-UIC
Verification PIN: 1393644144
```

Keygen : `python3 tools/solve.py <user> --check original/KeygenMe_3_SWD.exe` (Wine) → `Secret code -> PASS`, `Verification PIN -> PASS`.

## Analyse (objdump, `main` @ 0x140002BD0)

1. **Username** : 3 à 15 caractères (sinon nouvelle saisie).
2. **Secret code** (`0x140001EC0`) : 14 caractères `XXXX-XXXXX-XXX`, tirets en 4 et 10, le reste `isalnum`.
3. **PIN** (`0x140001F80`) : chiffres uniquement (`isdigit`), ≤ 10 caractères, `stoi` ≤ 0x7FFFFFFF.

### Vérification du secret (`0x140002100`)

`u = toupper(user)`. Pour chaque caractère c (char signé) à l'index i :
`s1 += c*(i+1)`, `s2 ^= c+i`, `s3 = s3*(c+3) % 100000` (s3 = 1 au départ).
Les trois groupes sont lus en **base 36** (`0x140001FF0` : chiffres → c-'0', lettres → c-0x37, donc majuscules) :

- A (4 car.) == `(s1 ^ 0x5A5A) % 36^3`
- B (5 car.) == `(s2*0x539 + s3) % 36^5` (le test est `B^A == v^A`)
- C (3 car.) == `(s1+s2+s3) % 36^3` (le test est `A+C == A+v`)

### Vérification du PIN (`0x140002910` → `0x1400025A0`)

`buf = toupper(user) + chr(len(secret) ^ 0x5A) + secret` (donc `'T'` au milieu). État `a=0xA3B1C2D3`, `b=0x1F2E3D4C`, puis pour chaque octet :
`a ^= c+17i ; a = rol(a, i%5+3) ; a += b ^ 0x9E3779B9 ; b ^= a + 0x83*c ; b = ror(b, i%7+2) ; b += (a<<3) ^ 0x7F4A7C15 ;` échange a/b si i impair.
Sortie `h = fmix32(a^b) & 0x7FFFFFFF` (finaliseur Murmur3).
Le binaire compare `g(h) ^ g(pin)` octet par octet à 0, avec `g(x) = rol(x ^ 0xA5A5A5A5, 7) + 0x3C6EF372` (bijective) : **PIN = h** en décimal.

## Vérification

Binaire d'origine sous `xvfb-run -a wine` : `petik` et `Wardrake` → PASS / PASS ; une entrée fausse → FAIL / FAIL.
