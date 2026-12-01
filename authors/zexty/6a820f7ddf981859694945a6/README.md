# Zexty's Extreme key validator

| | |
|---|---|
| **ID** | [`6a820f7ddf981859694945a6`](https://crackmes.one/crackme/6a820f7ddf981859694945a6) · [`ORIGIN.yml`](ORIGIN.yml) |
| **Auteur** | Zexty |
| **Plateforme** | Windows, .NET (net40, PE32 AnyCPU/32 bits), console, obfuscé par **VM maison** |
| **SHA-256** | `b47fb9e653a44df6845b5a1a11f81d1a1ced76e75752ed49c2c90200ee2c41fe` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/Extreme_key_validator.exe` | binaire d'origine (non modifié) |
| `tools/zexty-solve.py` | keygen (`-q`, `--check`) |
| `tools/vm-trace-harness.cs` (+ `.csproj.txt`) | harnais de trace des handlers de la VM (à renommer en `h.csproj`) |

## Réponse

Pas de username : une seule clé.

```
N0VAX-7C4DE-Q9R2K
```

```bash
python3 tools/zexty-solve.py          # Clé : N0VAX-7C4DE-Q9R2K
python3 tools/zexty-solve.py --check  # lance le vrai binaire (voir Vérification)
```

(Pas de `petik` ici : le crackme ne demande ni nom ni login.)

## Premier regard

- `file` : PE32 console, « Mono/.Net assembly », 717 Ko, `AssemblyName = test_app_for_obf`.
- Bannière « CINDERMARK CIPHER », saisie `XXXXX-XXXXX-XXXXX`, puis `INVALID FORMAT` / `ACCESS DENIED` / `ACCESS GRANTED`.
- `ilspycmd -p -o /tmp/z original/Extreme_key_validator.exe` : code C# illisible. Noms aléatoires, types `<PrivateImplementationDetails>…` vides, beaucoup de gardes `StackFrame(1).GetMethod().Module`, et toute la logique passe par un interpréteur de bytecode (plusieurs VM) dont les handlers sont des délégués `(int[] pile, ref sp, object[] pileObj, ref sp2, …)`. `decompiledotnet` n'était pas dispo dans le shell agent, d'où l'appel direct à `ilspycmd`.
- Le `.data` utile se lit tout de même dans `TC29zdKEGK92najDaBc.cs` : **cinq tables de 15 octets** (commentaires `Not supported: data(...)`).

## Flow

`Main` → VM → `Console.ReadLine` → `T3W6Kqfux6H.mhDj4uLUqgJps` (parse du format `XXXXX-XXXXX-XXXXX` → `byte[15]`) → `TJpRYdHDcxydikSC3Nr.miGEAVhQhVqV(byte[])` (validation, dans une VM) → bannière.

## Comment on trouve

1. **Exécuter l'exe sans Wine/mono** : copie dans `/tmp/run/k.exe` + un `k.runtimeconfig.json` (`net8.0`) et `dotnet k.exe` : le net40 tourne sur .NET 8 (oracle utilisable, `original/` jamais touché).
2. **Ancrage dynamique** : la VM appelle ses handlers via un tableau de délégués `CacheIO01llII….NodeOIolI01lIoOO` (48 entrées). Un harnais C# (`tools/vm-trace-harness.cs`) charge l'assembly, remplace `Console.In` par un lecteur dont `ReadLine` **encapsule chaque délégué** (expression tree) pour logger l'index du handler et le haut de la pile entière avant/après, puis rend la clé, et lance `EntryPoint`. Le tableau est peuplé avant (appel de `…Segmentl1oIO1O100o0ollIooI00Io`, qui n'a pas de garde StackFrame).
3. **Lecture de la trace** (clé quelconque, `ABCDE-FGHIJ-KLMNO`) : boucle de 15 tours avec, par tour *i* :

   | Handler | Effet observé | Table (TC29) |
   |---|---|---|
   | H5 | `i → perm[i]` : 7,1,12,4,… | `07 01 0C 04 0A 00 0E 06 03 0B 08 02 0D 05 09` |
   | H6 | `p → C[p]` (25, 140, 58, 254…) | `DE 8C C0 45 FE 45 1A 19 …` |
   | H7 | `→ E[i]` (167, 61, 193…) | `A7 3D C1 58 E2 96 0F B4 …` |
   | H8 | `→ D[i]` (1,5,3,7…) amplitude de rotation | `01 05 03 07 02 04 06 03 …` |
   | H9 | `→ B[i]` (17, 93, 41…) | `11 5D 29 0C C9 4D 36 A1 …` |

   Entre H8 et H9 la valeur empilée vaut **95** pour *i*=0 : `E[0]^C[7] = A7^19 = BE`, et `rotr8(BE,1) = 5F = 95` ✔. *i*=1 : `3D^8C=B1`, `rotr8(B1,5)=8D=141` ✔. Cette valeur est **indépendante de la clé saisie** (même trace avec `AAAAA-…`) : la VM reconstruit la clé attendue, elle ne transforme pas la saisie.
4. **Dernière opération** : le tableau de sortie observé (en dumpant les `object[]` de la VM) se remplit d'ASCII `4E 30 56 41 58 …`. Avec *i*=0 : `95 - 17 = 78 = 'N'`, *i*=1 : `141 - 93 = 48 = '0'`, *i*=2 : `127 - 41 = 86 = 'V'`. D'où

   `key[i] = (rotr8(E[i] ^ C[perm[i]], D[i]) − B[i]) mod 256`

   (le XOR avec les `B` testé en premier ne donnait pas de l'ASCII : `141^93 = 0xD0`, c'est bien une soustraction).
5. Les 15 valeurs → `N0VAX7C4DEQ9R2K` ; regroupées par 5 : **`N0VAX-7C4DE-Q9R2K`**.

## Prédicat consolidé

```python
key[i] = (rotr8(E[i] ^ C[perm[i]], D[i]) - B[i]) & 0xFF   # i = 0..14
```
Les tables sont stockées XORées en mémoire (`ScopedAccount608` & co.) mais les accesseurs `ActiveWindow721`, etc. refont le XOR : les valeurs lues sont les octets bruts de `TC29zdKEGK92najDaBc`.

## Vérification

```text
$ python3 tools/zexty-solve.py --check
Clé : N0VAX-7C4DE-Q9R2K
valide : True  |  AAAAA-AAAAA-AAAAA accepté : False
```
Équivalent manuel (`/tmp/run/k.exe` = copie de l'exe) : `echo N0VAX-7C4DE-Q9R2K | dotnet k.exe` → `ACCESS GRANTED` ; `AAAAA-AAAAA-AAAAA` → `ACCESS DENIED` ; `abc` → `INVALID FORMAT`. Preuve faite sous `dotnet` 8 (pas de Wine sur la machine), pas sous Windows natif.

## Notes

- Pas de GDB ni de debugger MCP : trace par hooks de délégués (.NET), pas de pas-à-pas.
- L'oracle `ACCESS DENIED` seul est inutilisable (clé de 15 caractères) ; c'est la trace des accès aux tables qui donne le prédicat.
- Piège : le XOR des tables en mémoire est symétrique (écriture + lecture), ne pas « décoder » deux fois.
