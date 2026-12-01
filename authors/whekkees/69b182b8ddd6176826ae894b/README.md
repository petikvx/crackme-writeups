# whekkees's my first low

| | |
|---|---|
| **ID** | [`69b182b8ddd6176826ae894b`](https://crackmes.one/crackme/69b182b8ddd6176826ae894b) |
| **Auteur** | whekkees |
| **Plateforme** | Windows PE64 console (MSVC, C++) |
| **SHA-256** | `1df748d64705afedbec3d984cf1a6589f6ecd2e2e5235682474f69c24a3881f2` |

| Fichier | Rôle |
|---|---|
| [`ORIGIN.yml`](ORIGIN.yml) | origine |
| `original/crackme2.exe` | binaire d'origine |
| `tools/crackme2-solve.py` | solveur |

## Réponse

**login `secret` / password `bdhrlj`**

```bash
python3 tools/crackme2-solve.py
```

## Premier regard

`strings` : `Hello my friend its my two crack me`, `Please enter ur login`, `Please enter ur password`, `good`, `bad`. Pas de chaîne en clair pour login/password.

## Comment on trouve

1. Xref des chaînes `.rdata` (`0x140003450` login, `0x140003484` good, `0x14000348c` bad) → fonction `0x1400012a0`.
2. Chaque saisie (longueur exigée **6**) est comparée octet par octet : `(saisie[i] ^ 0x55) == ref[i]`, où `ref` est construit sur la pile par immediates :
   - login : `mov dword [rbp-0x50], 0x27363026` + `mov word [rbp-0x4c], 0x2130` → `26 30 36 27 30 21`
   - password : `0x273d3137` + `0x3f39` → `37 31 3d 27 39 3f`
3. XOR `0x55` → `secret` et `bdhrlj`.
4. Si le login est faux, le programme saute à la fin sans message ; `bad` n'est affiché que si le password est faux (après login correct).

## Vérification (Wine)

```bash
printf 'secret\nbdhrlj\n' | xvfb-run -a /usr/lib/wine/wine64 original/crackme2.exe   # -> good
printf 'secret\nxxxxxx\n' | xvfb-run -a /usr/lib/wine/wine64 original/crackme2.exe   # -> bad
```

## Notes

Reverse statique (objdump) + Wine, sans GDB/x64dbg.
