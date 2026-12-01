# relunsec's JavyFlag

| | |
|---|---|
| **ID** | [`6a1ec0cad7ff92e1214c0283`](https://crackmes.one/crackme/6a1ec0cad7ff92e1214c0283) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | relunsec |
| **Plateforme** | WebAssembly (WASI), Javy 8.0.0 (QuickJS) |
| **SHA-256** | `f77349adb390932541d8c09370aaa5d5ec7deabca426111243335521a1f7ac85` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/flag.wasm` | binaire d'origine (1,2 Mo, non modifié) |
| `tools/javyflag-solve.py` | extrait le flag (`-q`, `--check`) |
| `tools/brotli_shim.py` | helper brotli (module `brotli` ou repli `node`) |
| `tools/run-wasi.mjs` | exécute le wasm sous Node WASI (stdin = argument) |

## Réponse

**`RELUNSEC{j3vy_1s_4w3s0m3}`**

```bash
python3 tools/javyflag-solve.py --check   # flag = RELUNSEC{j3vy_1s_4w3s0m3}
python3 tools/javyflag-solve.py -q
```

Pas de username : pas d'exemple `petik` applicable.

## Premier regard

```bash
file original/flag.wasm     # WebAssembly (wasm) binary module version 0x1 (MVP)
strings -n 6 original/flag.wasm | grep -i quickjs   # moteur QuickJS embarqué
```

Imports `wasi_snapshot_preview1` ; la section custom `producers` finit par `processed-by: Javy 8.0.0` (JS → QuickJS compilé dans le wasm). Le gros du fichier est le moteur QuickJS (messages d'erreur « invalid opcode… », etc.), donc `strings` sur le moteur est du bruit.

## Flow

Le module n'a pas de prédicat : il n'attend rien, n'affiche rien. Lancé sous Node WASI (`tools/run-wasi.mjs`) avec n'importe quelle entrée sur stdin (`abc`, `petik`, vide), il sort en code 0 sans aucune sortie. Le « flag » est une donnée embarquée à retrouver.

## Comment on trouve

1. **Ancrage** : en fin de fichier, après le data segment, on voit en clair `function.mjs`, `flag_encoded_hex_bytes` puis le bytecode QuickJS, et une custom section `javy_source`.
2. **Bytecode** : juste après le nom `flag_encoded_hex_bytes`, on lit la suite `\xbe R \xbe E \xbe L \xbe U \xbe N \xbe S \xbe E \xbe C \xbe { …`. L'opcode QuickJS `0xbe` est un `push_i8` : chaque octet ASCII du tableau est poussé un à un. Regex dans le solveur : `\)((?:\xbe[\x20-\x7e]){8,})&`, puis on garde un octet sur deux.
3. **Source** : la custom section `javy_source` est la source JS compressée en **brotli** (piège : ce n'est ni zlib ni gzip). Décompressée :

```js
const flag_encoded_hex_bytes = [
    0x52, 0x45, 0x4C, 0x55, 0x4E, 0x53, 0x45, 0x43,
    0x7B, 0x6A, 0x33, 0x76, 0x79, 0x5F, 0x31, 0x73,
    0x5F, 0x34, 0x77, 0x33, 0x73, 0x30, 0x6D, 0x33,
    0x7D
];
```

4. **Décodage** : ce sont les codes ASCII : `52 45 4C 55 4E 53 45 43` = `RELUNSEC`, `7B` = `{`, `6A 33 76 79 5F 31 73 5F 34 77 33 73 30 6D 33` = `j3vy_1s_4w3s0m3`, `7D` = `}`.

`--check` vérifie que la source brotli et le bytecode donnent la même chaîne.

## Vérification

- `python3 tools/javyflag-solve.py --check` → `[ok] source brotli == bytecode QuickJS` puis le flag.
- Exécution du binaire d'origine sous Node WASI (`node tools/run-wasi.mjs original/flag.wasm abc`) : code de sortie 0, aucune sortie.

**Limite** : le binaire n'ayant aucun check ni affichage, il n'y a pas de cas OK/KO à tester en live. La vérification est donc statique (deux sources internes concordantes), pas un « accepté / refusé » du programme. Je n'ai pas pu confirmer le format du flag auprès du site.

## Notes

- Aucun GDB / debugger utilisé : reverse 100 % statique.
- Le nom `flag_encoded_hex_bytes` suggère un encodage, mais ce sont de simples octets ASCII hex, sans XOR.
