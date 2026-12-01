# CorpCons's CrackMePlease

| | |
|---|---|
| **ID** | [`69723a0e9bf7b8997653a68b`](https://crackmes.one/crackme/69723a0e9bf7b8997653a68b) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur (site)** | CorpCons |
| **Auteur (local)** | corpcons |
| **Plateforme** | Windows PE64 console, C++ MSVC **build Debug** (RTC, `/JMC`, ~2,6 Mo) |
| **SHA-256** | `326b5c0e79584c0f20a66d153278d3717b68695a89c6dfc6f47940f4be079085` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/CrackMePlease.exe` | binaire d'origine (non modifié) |
| `analysis/check-disasm.txt` | `objdump -d` de la fonction principale (≈ `0x140128a90`) |
| `tools/crackmeplease-solve.py` | solveur (`-q`, `--check`) |
| `tools/sha-emu-recon.py` | recon : émule la fonction clé du binaire avec Unicorn (preuve que le hash vient bien du binaire) |

## Réponse

**Password : `58040d5b5c`** (pas de user — l'exemple `petik` ne s'applique pas).

```bash
python3 tools/crackmeplease-solve.py          # affiche hash + password
python3 tools/crackmeplease-solve.py -q       # 58040d5b5c
python3 tools/crackmeplease-solve.py --check  # + déchiffre le message de succès
```

Message de succès attendu : `Hurrayyy! You did it!!! Sorry for my bad code I am new to programming`.

## Premier regard

- `file` : PE32+ console x86-64 ; `diec` absent de la machine, pas de packer visible (sections `.text/.rdata/.data/.pdata/.msvcjmc…`, `.msvcjmc` = Debug).
- `strings` : en vrac `password`, `tobe`, `prank`, `enter`, `cryptedkey`, `success`, `input` — ce ne sont **pas** des messages mais les **noms des variables locales** (tables `_RTC_vardesc` du `/RTC1`) de la fonction principale. Ça donne le rôle de chaque `std::string` locale.
- Aucun message lisible : les textes sont stockés décalés (+1 par caractère) ou en hex XORé.

## Flow

Fonction principale à `0x140128a90` (repérée via le `_RTC_framedesc` à `0x140310950`, 7 variables, référencé par `lea rdx,[rip+…]` en `0x140128e7d`) :

```
password   = "fantasticClock711"                          # leurre
tobe       = "gboubtujdDmpdl822"                          # = leurre +1
prank      = "Kvtu!ljeejoh/!Ju(t!opu!uibu!fbtz"           # +1 → "Just kidding. It's not that easy"
enter      = "Foufs!uif!Qbttxpse;!"                       # +1 → "Enter the Password: "
cryptedkey = "050f5250085550560607"                       # hex
success    = "794111175a4b…"                              # hex, 70 octets
```

1. affiche `enter` (décalé −1), lit `input` ;
2. si `input == decal(tobe)` = `fantasticClock711` → affiche `prank` (« Just kidding… ») : **fausse piste** ;
3. sinon `key = f(.text)` (fonction `0x1401234d0`), `pw = xor_hex(cryptedkey, key)` ; si `input == pw` → affiche `decal(xor_hex(success, key))`, puis `pause`.

## Comment on trouve

1. **Ancrage** : `strings` → noms RTC ; recherche du pointeur vers le tableau de `vardesc` (`0x310790`) puis du `lea` vers le `framedesc` (`0x310950`) → fonction `0x140128a90`. `objdump -d -M intel --start-address=0x140128800 …` (sortie dans `analysis/check-disasm.txt`). Les `call` passent par des thunks `jmp` (link incrémental) vers les vrais corps (`0x140124570`, `0x140125070`, `0x1401234d0`…).
2. **Chaînes** : les constructeurs `std::string(const char*)` prennent des littéraux en `.rdata` (`0x312cc8…0x312d60`). Les décalages « +1 » sont défaits par `0x140125070` : `for c in s: out += c-1` (`movsx eax,[..]; dec eax`). Ça donne `fantasticClock711`, `Enter the Password: `, etc. Piège : `fantasticClock711` est un **leurre** (`tobe`/`password`) qui ne mène qu'au message « prank ».
3. **XOR hex** `0x140124570` : boucle `i += 2` ; `strtol(2 caractères, 16)` → octet, XOR avec `key[(i/2) % len(key)]`.
4. **Clé** `0x1401234d0` : `GetModuleHandleA(NULL)` → parse l'en-tête PE → boucle sur les `IMAGE_SECTION_HEADER` (`imul rax,rax,0x28`), compare le nom à `".text"` (`0x312c9c`) ; sur match : `start = base + VirtualAddress`, `end = start + Misc.VirtualSize`, hash de `[start,end)` puis hex minuscule. Si aucune section ne correspond la fonction renvoie `"Error"`.
5. **Identification du hash** : la boucle de compression (`0x140123e87…0x140124053`, ajouts finaux `0x140124058…`) manipule 8 variables d'état. Via Unicorn (`tools/sha-emu-recon.py`), le 1er passage montre l'IV `6a09e667 bb67ae85 3c6ef372 a54ff53a 510e527f 9b05688c…` → **SHA-256**, **33840 blocs** = 33839 pleins + 1 de padding pour `0x210bdd` octets. Le digest final émulé = `07bd81e43da19f52f7dfcdbfb6de88f3449fcfd742faa8d912586850775b90bd` = `hashlib.sha256(.text)` calculé à la main.
6. **Calcul** (`.text` n'a aucune relocation, donc le hash mémoire = hash fichier de `raw[0:VirtualSize]`) :

```
key = "07bd81e43da19f52f7dfcdbfb6de88f3449fcfd742faa8d912586850775b90bd"   # 64 car. ASCII
cryptedkey = 05 0f 52 50 08 55 50 56 06 07
key[0..9]  = 30 37 62 64 38 31 65 34 33 64   ("07bd81e43d")
XOR        = 35 38 30 34 30 64 35 62 35 63   = "58040d5b5c"
```

Contre-épreuve : le même `key` sur `success` (XOR puis −1 par caractère) donne le message « Hurrayyy! … » — si la clé était fausse on obtient du bruit.

## Vérification

Pas de Wine ni de debugger sur la machine de travail : preuve **par émulation du code d'origine** (Unicorn, PE mappé à `0x140000000`, IAT stubbée) + déchiffrement du message de succès.

```text
$ python3 tools/crackmeplease-solve.py --check
SHA-256(.text) = 07bd81e43da19f52f7dfcdbfb6de88f3449fcfd742faa8d912586850775b90bd
password       = 58040d5b5c
message succès : Hurrayyy! You did it!!! Sorry for my bad code I am new to programming [OK]

$ python3 tools/sha-emu-recon.py | tail -1      # fonction 0x1401234d0 émulée
33840 07bd81e43da19f52f7dfcdbfb6de88f3449fcfd742faa8d912586850775b90bd
```

Cas KO : copie du binaire avec **1 octet** de `.text` modifié → hash `5f9d6ee0…`, mot de passe dérivé `0ik4>05f42` et message de succès illisible (`--check` rc=1).

**Limite honnête** : l'exécution complète de l'exe (saisie `58040d5b5c` → message) n'a **pas** été faite faute de Wine ; l'émulation s'arrête dans la CRT (locale) après le hash. À rejouer avec `xvfb-run -a wine original/CrackMePlease.exe` ou sous Windows.

## Notes

- Le binaire est **auto-intègre** : patcher `.text` (ex. `nop` sur le `jne`) change la clé, donc le mot de passe et le message — le crack classique casse la clé. Mot de passe valable pour **cet** exécutable exactement (SHA-256 ci-dessus).
- Le leurre `fantasticClock711` affiche seulement le message « prank ».
- Pas de GDB, pas d'IDA ni x64dbg (indisponibles) : reverse 100 % statique `objdump` + Unicorn, donc pas de section « Debug GDB ».
