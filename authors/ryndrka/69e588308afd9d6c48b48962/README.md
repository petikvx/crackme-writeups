# ryndrka's Enigma CrackMe v1.0

| | |
|---|---|
| **ID** | [`69e588308afd9d6c48b48962`](https://crackmes.one/crackme/69e588308afd9d6c48b48962) · [`ORIGIN.yml`](ORIGIN.yml) |
| **Auteur** | ryndrka |
| **Plateforme** | ZIP contenant un PE64 console (Windows) **et** un ELF64 statique non strippé (Linux), même algo |
| **Type** | Name / Serial (keygen), format `XXXX-XXXX-XXXX-XXXX` (hex) |
| **SHA-256 (zip)** | `231aef200c967549339f059aa1ed6c19e84bbd5512df0a76b5a9356ff8537571` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/enigma_crackme.zip` | archive d'origine (mot de passe `crackmes.one`), **non modifiée** |
| `analysis/extracted/` | `unzip -P crackmes.one` : `enigma_crackme.exe`, `enigma_crackme_linux`, `README.txt` |
| `tools/enigma-solve.py` | **keygen** (`--name`, `-q`, `--check <ELF>`) |
| `tools/enigma-recon-unicorn.py` | recon : émule `transform()` de l'ELF sous Unicorn |

## Réponse

| Name | Serial |
|---|---|
| `petik` | **`0736-44CF-E8EB-AB12`** |

```bash
python3 tools/enigma-solve.py --name petik            # name=petik  serial=0736-44CF-E8EB-AB12
python3 tools/enigma-solve.py -q --check analysis/extracted/enigma_crackme_linux
```

## Premier regard

```bash
unzip -P crackmes.one original/enigma_crackme.zip -d analysis/extracted
file analysis/extracted/*   # ELF 64 statique "not stripped", PE32+ console
nm -n enigma_crackme_linux | grep -E 'main|validate_serial|derive_key|transform'
```

L'ELF étant statique mais **avec symboles**, on retrouve directement les fonctions de l'auteur :

| Symbole | VMA |
|---|---|
| `main` | `0x402ed0` (lit Name / Serial, appelle `validate_serial`) |
| `validate_serial` | `0x406aa0` |
| `derive_key` | `0x409cb0` |
| `transform` → `__rt_transform.interp` | `0x40a230` → `0x40a290` |
| `.init_rt` | `0x40a240` (initialise les globales `__ga`, `__gb`) |

Le programme est **obfusqué** : prédicats opaques (`ga²-ga*(ga-1)-ga+2` vaut toujours 2, `ga|~ga == -1`), control-flow flattening (états `imul 0x45d9f3b7`), MBA (`x^y` écrit `x+y-2*(x&y)` …) et `transform` est une **mini-VM** à bytecode chiffré. `strings` ne donne rien d'utile (les messages sont reconstruits octet par octet dans `main`).

## Flow

```
Name: <nom>   Serial: <XXXX-XXXX-XXXX-XXXX>
validate_serial(name, serial):
  - format : 19 caractères, tirets en 4/9/14, hex ailleurs  -> 4 mots de 16 bits p[0..3]
  - h  = derive_key(name, len)
  - e0 = transform(h)              & 0xffff
  - e1 = transform(h ^ 0xa5a5a5a5) & 0xffff
  - e2 = transform(h ^ e0)         & 0xffff
  - e3 = e0 ^ e1 ^ e2
  - OK  <=>  p[i] == e[i] pour i=0..3   (OR des XOR = 0)
```

## Comment on trouve

Pas de décompilateur ici (pas de `decc`, ni gdb/wine sur la machine) : tout est fait avec `objdump` + **Unicorn** (émulation de `validate_serial` seule, `__ga`/`__gb` posés à la main comme `.init_rt`).

1. **`derive_key`** (`objdump -d --start-address=0x409cb0`) : l'MBA est bruyante mais les constantes parlent : `0x811c9dc5` (offset basis FNV), `imul 0x1000193` (prime FNV), `shr 0x10`. Après simplification (`x^y = x+y-2(x&y)`), la boucle est
   ```
   h = 0x811c9dc5
   pour chaque octet c : h = (h ^ c) * 0x01000193 ; h ^= h >> 16
   ```
   Confirmé : `petik` → `0xfdbd05be`, identique à l'argument capturé par un hook sur `transform`.

2. **Appels à `transform`** : on émule `validate_serial("petik", …)` en hookant `0x40a230`. Les arguments ne dépendent que du nom : `0xfdbd05be` (= `h`), `0x5818a01b` (= `h ^ 0xa5a5a5a5`), `0xfdbd0288` (= `h ^ 0x736`, où `0x736` est la 1re sortie basse). Retours : `0xcdca0736`, `0xd36644cf`, `0x3762e8eb` → mots attendus `0736`, `44CF`, `E8EB` (masque `0xffff`, cf. `add ecx,0xffff` dans la MBA).

3. **Comparaison finale** (`0x4092a7` → `0x4098a4`) : un tableau de 4 mots attendus (`[rbp-0x40+4i]`) est XORé avec les 4 mots parsés du serial et OR-é dans un accumulateur (`[rbp-0x84]`) ; le serial est bon ssi 0. Dump de la pile à `0x4098a4` pour `petik` : attendus `0x736, 0x44cf, 0xe8eb, 0xab12` — le 4ᵉ mot n'est pas un appel à `transform` ; test sur 2 noms : `0736^44cf^e8eb = ab12`, `92fc^0e47^292c = b597` (`petix`) → **e3 = e0^e1^e2**.

4. **`transform` = mini-VM** : l'interpréteur (`0x40a290`) lit un bytecode en `.rodata` `0x4860fc` (une boucle lit les 65 dwords au début : contrôle d'intégrité), déchiffre chaque mot par `w = code[pc] ^ key(pc)` avec `key = x - 2*(x & 0xd719ab91) - 0x28e6546f`, `x = pc*0x45d9f3b7`, puis décode `op = w>>24`, `a = (w>>20)&15`, `b = (w>>16)&15`, `imm = w&0xffff` et saute par table (`0x486010`). Plutôt que d'écrire un désassembleur complet, j'ai déchiffré les 72 mots avec la formule (fidèle : mêmes mots que ceux vus à l'exécution) : les données immédiates sautent aux yeux —
   `0xd`, `0x5bd1e995`, `0xf`, `0x27d4eb2d`, `0xb` : ce sont des décalages 13 / 15 / 11 et des multiplicateurs de type Murmur. Les opcodes `0x2ef000x/0xdcf000x` en fin de programme ne font que ré-assembler les 4 octets (identité).
   Hypothèse :
   ```
   x ^= x >> 13 ; x *= 0x5bd1e995 ; x ^= x >> 15 ; x *= 0x27d4eb2d ; x ^= x >> 11
   ```
   Validée contre l'émulation de la vraie VM sur `1`, `0xfdbd05be`, `0x12345678` (`T(0)=0` aussi) : **égalité exacte**.

5. **Assemblage pour `petik`** :
   ```
   h  = 0xfdbd05be
   e0 = mix(0xfdbd05be)            = 0xcdca0736 -> 0736
   e1 = mix(0xfdbd05be^0xa5a5a5a5) = 0xd36644cf -> 44CF
   e2 = mix(0xfdbd05be^0x0736)     = 0x3762e8eb -> E8EB
   e3 = 0736 ^ 44CF ^ E8EB         = AB12
   ```

Pièges : l'argument de `transform` n'est pas directement la saisie (le serial n'intervient que dans la comparaison finale) ; les 3 premières sorties sont tronquées à 16 bits ; le 4ᵉ mot est un XOR et non une 4ᵉ passe par la VM ; `strings` ne montre ni prompts ni messages (construits octet par octet).

## Vérification (binaire d'origine, ELF natif)

Pas de Wine sur la machine : la preuve live est faite sur l'**ELF d'origine** (extrait du zip, même algorithme que le PE), pas sur le `.exe`.

```text
$ python3 tools/enigma-solve.py --check analysis/extracted/enigma_crackme_linux
name=petik  serial=0736-44CF-E8EB-AB12
*** SUCCESS! Serial is valid. ***
```

Aussi OK via `--name` : `abc` → `121E-6A62-C532-BD4E`, `John Doe` → `254F-593C-9977-E504`, `petix` → `92FC-0E47-292C-B597`, un nom de 24 caractères → `6C1F-4C7B-5132-7156`.

KO :

```text
$ printf 'petik\n0736-44CF-E8EB-AB13\n' | ./enigma_crackme_linux     # dernier mot faux
*** FAILED. Invalid serial. ***
$ printf 'ab\n1001-877F-6D96-FAE8\n' | ./enigma_crackme_linux        # nom < 3 car. : refusé même avec le serial calculé
*** FAILED. Invalid serial. ***
```

## Notes

- Aucun GDB utilisé (indisponible) : analyse statique + émulation Unicorn ; pas de section « Debug GDB ».
- Le `.exe` n'a pas été exécuté ; l'algorithme n'a été reversé que sur l'ELF (le README de l'auteur annonce le même programme pour les deux plateformes).
- Ce n'est **pas** une vraie machine Enigma malgré le titre : tout tient en FNV-1a + un finaliseur de hash type Murmur.
