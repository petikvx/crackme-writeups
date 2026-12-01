# Lacks's Level 5

| | |
|---|---|
| **ID** | [`6a512a7b71ee08cad748dcb6`](https://crackmes.one/crackme/6a512a7b71ee08cad748dcb6) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Lacks |
| **Plateforme** | Windows PE64 console (MSVC, C++) |
| **SHA-256** | `7757c4fe43e428d98819869f97a9aa06db33b80ecc2a67ccdf4498a782ba642e` |

| Dossier | Contenu |
|---|---|
| `original/level5.exe` | binaire d'origine (non modifié) |
| `tools/level5-solve.py` | keygen + `--check` (Wine) |

## Réponse

Pas de nom d'utilisateur : deux entiers non signés.

| Part 1 | Part 2 | Flag |
|---|---|---|
| `1700` | `5565` | `Victory!` |

```bash
python3 tools/level5-solve.py            # affiche la solution
python3 tools/level5-solve.py --check original/level5.exe   # preuve sous wine64 + xvfb
```

(`petik` n'est pas utilisable ici : le crackme ne demande pas de login.)

## Premier regard

`file` : PE32+ console x86-64. Strings utiles : `Enter Key Part 1:`, `Enter Key Part 2:`, `[+] LICENSE VALIDATED!`, `[+] Flag:`, `[-] INVALID LICENSE KEY!`, `[-] Decrypted output:`, ` (Garbage!)`. Le code `cpuid` / `GenuineIntel` appartient au CRT, pas au crackme.

## Flow

`main` (VA `0x140001210`) lit deux `unsigned int` avec `cin >>`, teste leur validité (sinon « Invalid input. »), puis calcule une chaîne déchiffrée et l'affiche **dans les deux cas** : « Flag: » si OK, « Decrypted output: … (Garbage!) » sinon.

## Comment on trouve

Ancrage : `objdump -d -M intel original/level5.exe`, fonction à `0x140001210` (xrefs sur les strings de `.rdata`). `decc`/IDA n'étaient pas disponibles, lecture directe de l'asm.

1. **Table chiffrée** (init CRT, `0x140001000`) : deux immediates posés sur la pile puis copiés dans un buffer de 8 octets (`operator new(8)`) stocké dans un `std::vector<uint8_t>` global (`0x1400051e0..0x1400051e8`) :
   `mov [rsp+0x30],0xc9ded4eb` / `mov [rsp+0x34],0x9cc4cfd2` → octets LE `eb d4 de c9 d2 cf c4 9c`.
2. **Déchiffrement** (`0x140001340`) : pour chaque octet de la table, `r9b = dil ^ [rbx]` où `dil` = octet bas de Part 2 (`edi = [rbp-0x38]`) ; le résultat est ajouté à une `std::string`.
3. **Prédicat** (`0x14000138a`), A = Part 1 (`r8d`), B = Part 2 (`edi`) :
   ```asm
   test r8d,r8d ; je fail                ; A != 0
   mov eax,0xf0f0f0f1 ; mul r8d ; shr edx,4 ; imul ecx,edx,0x11 ; cmp r8d,ecx ; jne fail
                                         ; division par 17 (magic) : A % 17 == 0
   xor r8d,0x1337 ; add r8d,0x2a ; cmp edi,r8d ; jne fail   ; B == (A ^ 0x1337) + 0x2a
   ```
4. **Assemblage** : le flag n'est lisible que si `B & 0xff` = clé XOR correcte. On teste les 256 clés sur la table : seule `0xBD` donne du texte pertinent (`Victory!`). Il faut donc A multiple de 17 avec `((A ^ 0x1337) + 0x2a) & 0xff == 0xBD`. Plus petit A : `1700` → `1700 = 0x6A4`, `0x6A4 ^ 0x1337 = 0x1593`, `+ 0x2a = 0x15BD = 5565` (octet bas `0xBD` ✔).

Piège : le programme affiche la chaîne XORée même en cas d'échec ; il ne faut pas confondre « sortie lisible » et « clé valide » — ici les deux coïncident uniquement avec la bonne clé, et le prédicat sur A/B est le vrai garde.

## Vérification

- OK : `printf '1700\n5565\n\n' | xvfb-run -a wine64 original/level5.exe` → `[+] LICENSE VALIDATED!` / `[+] Flag: Victory!` (fait par `--check`).
- KO : entrées `17` / `5` → `[-] INVALID LICENSE KEY!` + `Decrypted output: ���������� (Garbage!)`.

Aucune session GDB / debugger : analyse statique + exécution Wine.
