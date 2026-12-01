# Moonlight's Nebula

| | |
|---|---|
| **ID** | [`69b02a0a0f5b9757a6a5f7ea`](https://crackmes.one/crackme/69b02a0a0f5b9757a6a5f7ea) |
| **Auteur** | Moonlight |
| **Plateforme** | Windows PE64 console (MinGW C++, strippé) |
| **SHA-256** | `e3d729b694d7309c8694cf18aee91f935a3086430cb1608b641c9dc716ed065a` |

| Fichier | Rôle |
|---|---|
| [`ORIGIN.yml`](ORIGIN.yml) | origine |
| `original/Nebula.exe` | binaire d'origine |
| `tools/nebula-solve.py` | keygen / `--check` |

## Réponse

Keygen (nombreuses clés valides), ex. : **`!"!A-0A{R-%ZZS`**

```bash
python3 tools/nebula-solve.py -q
python3 tools/nebula-solve.py --check '!"!A-0A{R-%ZZS'
```

## Premier regard

Binaire console, aucune chaîne utile avec `strings` : les messages sont chiffrés par XOR `0x5a` dans `.data` (déchiffrés en place au démarrage, `0x140001440..`). Anti-debug (`IsDebuggerPresent`, `CheckRemoteDebuggerPresent`, message « Debugger detected »). Au lancement : `Enter activation key:` puis `ACCESS DENIED` / `ACCESS GRANTED` + `Welcome to Nebula`.

## Comment on trouve

1. Chercher les chaînes XOR `0x5a` (`ACCESS`, `activation`) dans le fichier → `.data` VA `0x1400c3000..`.
2. `lea` vers ces adresses dans le code (script capstone) → boucle principale `0x1400c11xx`, qui appelle le validateur `0x140001560`.
3. Validateur (`objdump -d -M intel`), clé = `std::string` de 14 octets :
   - `len == 14`, `key[4] == '-'`, `key[9] == '-'` ;
   - somme sur les `key[i] != '-'` de `f(key[i], i)` (`0x140001540`) `== 0x539` (la constante initiale `[0x1400f3030]` s'annule) ;
   - `key[0] ^ key[5] == 0x11` ;
   - `key[2] + key[7] == 0x9c` ;
   - `2*key[10] == key[1] + 0x28`.
4. `f(c, i)` : `e = (3*i + 0x5a) ^ (int8)c ; ((2*e) | (e >> 7 arith)) + 7*i`, tronqué à 8 bits.
5. Solveur : DP sur la somme cible (groupes couplés (0,5), (2,7), (1,10) + 6 positions libres).

## Vérification

```bash
printf '!"!A-0A{R-%ZZS\n' | xvfb-run -a /usr/lib/wine/wine64 original/Nebula.exe
# -> ACCESS GRANTED / Welcome to Nebula
printf 'test\n' | ...                 # -> ACCESS DENIED
```

Testé sous Wine : clé générée → `ACCESS GRANTED`, `test` → `ACCESS DENIED`.

## Notes

Pas de GDB/x64dbg : reverse statique + Wine uniquement.
