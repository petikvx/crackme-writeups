# Lacks's Level 9

| | |
|---|---|
| **ID** | [`6a512b0ba6d88566c06d765f`](https://crackmes.one/crackme/6a512b0ba6d88566c06d765f) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Lacks |
| **Plateforme** | Windows PE64 console (MSVC, C++) |
| **SHA-256** | `cde4b2e87bf06a4001f730cfd4243b1c659ad82e15024a19f8cd5033a7ee25d8` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/level9.exe` | binaire d'origine |
| `tools/level9-solve.py` | solveur (`-q`, `--check`) |

## Réponse

**Mot de passe (8 caractères, pas de nom d'utilisateur) : `lrys'ume`** (l'apostrophe fait partie du mot de passe).

```bash
python3 tools/level9-solve.py -q      # lrys'ume
python3 tools/level9-solve.py --check
```

(Pas de login : l'exemple `petik` ne s'applique pas.)

## Premier regard

`file` : PE32+ console x86-64. Strings : `Enter 8-Letter Password:`, `[+] Correct! Decrypted flag:`, `[-] Access Denied. Decrypted output:`, `(Garbage!)`.

## Flow

`main` à `0x1400012d0` environ (fonction qui référence les chaînes `0x1400043c8..0x140004428`) :

1. affiche la bannière, lit une ligne (`std::getline`, `0x140001930`) ;
2. `sum = Σ movsx(c)` sur tous les caractères (boucle SSE puis scalaire, `0x140001379–0x14000142b`), `key = ~sum` (`not dil`, `0x140001430`) ;
3. déchiffre le vecteur global de 8 octets `bc 8d 9f 9f cd cd cd cd` (initialisé dans le CRT init `0x140001000`) en `octet ^ key` (`0x140001460`) ;
4. si la longueur vaut 8 (`cmp r12,8`, `0x1400014a7`), teste le prédicat ci-dessous ; succès → « Correct! Decrypted flag », sinon « Access Denied … (Garbage!) ». La sortie déchiffrée est affichée dans les deux cas.

## Comment on trouve

Ancrage : `objdump -d -M intel original/level9.exe`, recherche des `lea rdx,[rip+…]` vers `.rdata`, puis lecture autour de `0x1400014a7` (pas de `decc` disponible dans cet environnement ; objdump a suffi).

```asm
1400014b9: mov ecx,[rax]        ; a = u32 LE des octets 0..3
1400014c3: mov edx,[rax+4]      ; b = u32 LE des octets 4..7
1400014c6: lea eax,[rdx+rcx]    ; s = a + b
1400014c9: xor edx,eax          ; d = b ^ s
1400014cb: lea ecx,[rdx+0x1337] ; d + 0x1337
1400014d1: xor ecx,eax          ; c = (d+0x1337) ^ s
1400014d3: cmp ecx,0x656d4278   ; c == 0x656d4278
1400014db: lea eax,[rdx+rcx]    ; d + c
1400014de: cmp eax,0x22f8d52c   ; == 0x22f8d52c
```

Inversion (tout en mod 2³²), le système est entièrement déterminé :

- `c = 0x656d4278` ; `d = 0x22f8d52c − c = 0xbd8b92b4` ;
- `s = c ^ (d + 0x1337) = 0xd8e6e793` ;
- `b = d ^ s = 0x656d7527` → octets `27 75 6d 65` = `'ume` ;
- `a = s − b = 0x7379726c` → octets `6c 72 79 73` = `lrys` ;
- mot de passe = `lrys` + `'ume` = **`lrys'ume`**. Solution unique.

Piège : le XOR final avec `key = ~sum` ne conditionne pas l'accès, il ne sert qu'à déchiffrer l'affichage ; avec le bon mot de passe le « flag » déchiffré vaut `{JXX` suivi de 4 `\n` (les 4 derniers octets du vecteur sont `0xcd` non initialisés d'un `new`/MSVC debug fill).

## Vérification

Wine (`wine64` + `xvfb-run`, préfixe dans `$HOME`) sur le binaire d'origine :

```bash
echo "lrys'ume"  | WINEDEBUG=-all xvfb-run -a /usr/lib/wine/wine64 original/level9.exe
# [+] Correct! Decrypted flag: {JXX
echo "lrysXume"  | … # KO
# [-] Access Denied. Decrypted output: *\x1b\t\t[[[[ (Garbage!)
```

## Notes

- Aucune session GDB / debugger : reverse 100 % statique + preuve Wine.
- Mot de passe contenant une apostrophe : à protéger dans un shell (`"lrys'ume"`).
