# wrestlemantuck's Medium Crackme

| | |
|---|---|
| **ID** | [`6a0d4b013fba64e45dceab0d`](https://crackmes.one/crackme/6a0d4b013fba64e45dceab0d) · [`ORIGIN.yml`](ORIGIN.yml) |
| **Auteur** | wrestlemantuck |
| **Plateforme** | Windows PE64 (apphost) + `MyCrackme.dll` .NET (net10.0, obfusqué par renommage + strings XOR) |
| **SHA-256 (zip)** | `ce669c6b3b478f2177ce0469ad50ba9b30614ba328ad058583520868ea5a5250` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/wrestlecrackme.zip` | archive d'origine (mot de passe `crackmes.one`) |
| `analysis/extract/wrestlecrackme/` | zip extrait (`MyCrackme.exe`, `MyCrackme.dll`, runtimeconfig) |
| `tools/wrestlemantuck-solve.py` | keygen + `--check` live |
| `tools/il-dump.py` | mini-désassembleur IL (dnfile) utilisé pour lire la DLL |

## Réponse

Le serial dépend du nom (≥ 4 caractères) :

| Username | Serial |
|---|---|
| `petik` | **`59D64045A4873356`** |

```bash
python3 tools/wrestlemantuck-solve.py            # user=petik
python3 tools/wrestlemantuck-solve.py -u petik -q
python3 tools/wrestlemantuck-solve.py --check    # lance la DLL et vérifie « Access Granted »
```

## Premier regard

- `MyCrackme.exe` : apphost natif PE32+ (contient la liste de processus d'analyse en clair mais c'est le lanceur .NET) ; `MyCrackme.dll` : assembly .NET, `runtimeconfig` = `net10.0`.
- `strings` sur la DLL : noms obfusqués (`MaopsMAepMa`, `JonaUAp9e98`…), champs nommés par un SHA-256 (`<PrivateImplementationDetails>`, données `RVA` de tailles 10…19) → **les messages sont chiffrés** (pas de « Access Granted » en clair).
- `ilspycmd` plante sur cette DLL (`Version.ToString(fieldCount)` sur une AssemblyRef) ; je suis donc passé par un désassembleur IL maison (`tools/il-dump.py`, basé sur `dnfile`).

## Flow

`Main` (RVA 0x2050) :
1. `JonaUAp9e98(blob)` → titre de la console ; 
2. anti-analyse : `MOauinfpaYe` (Debugger.IsAttached / IsLogging), `MaiopdmaU` (processus `x64dbg`, `x32dbg`, `ida`, `dnspy`, `wireshark`, `fiddler`, VM…), `mfdsipoMAinop` (Sleep 500 ms, échec si < 450 ms écoulées), `MaopmsAieOspa` (SHA-256 de la DLL, « Tamper detected » si les 2 premiers octets sont nuls → jamais vrai en pratique) — chaque détection appelle `cR6tX9mVb2Nq8LpY4sWzKaJf` = message déchiffré + `Environment.FailFast` ;
3. lit `Username: ` puis `Serial: `, appelle `MaopsMAepMa(user, serial)` ; vrai → « Access Granted » (vert), sinon « Access Denied » (rouge).

## Comment on trouve

**Décodage des chaînes** (`JonaUAp9e98`, 0x22a8) : `out[i] = blob[i] ^ K` avec `K = Mapgus9w0ma`, initialisé dans le `.cctor` (RVA 0x257a) par `ldc.i4.s 90; stsfld` → **K = 0x5A**. XOR de chaque blob RVA : `Access Granted`, `Access Denied`, `Username: `, `Serial: `, `Advanced Crackme`, `Debugger detected`, `Tamper detected`, `ADMIN-ACCESS`… (le padding `ZZZ` visible à la lecture brute n'est que le XOR de `00`).

**Vérification** (`MaopsMAepMa`, 0x2154) :

```
if (user.Length < 4)  return mAiaoApmMan();      // leurre
h = MansoPAmirs0aMo(user);                        // 16 hex
return MAundosayAPfremi(serial, h);               // comparaison (len égale + XOR cumulé, Sleep(5) par char)
```

- `mAiaoApmMan` (0x251c) : déchiffre `ADMIN-ACCESS` (12 car.) et teste `Length == 5` → **toujours faux** : la « backdoor admin » pour noms courts est un leurre.
- `MansoPAmirs0aMo` (0x218c), corps IL (`ldelema` / `stind.i1`) :

```
b = UTF8(user)
for i in 0..len-1: b[i] ^= (byte)(K + i)          // K = 0x5A
h = SHA256(b)
return concat( h[j].ToString("X2") for j in 0..7 ) // 8 octets -> 16 hex MAJ
```

- `MAundosayAPfremi` (0x2244) compare `serial` et ce hash caractère par caractère (longueurs égales obligatoires, `Sleep(5)` anti-timing).

**Exemple `petik`** : octets `70 65 74 69 6b` XOR `5A 5B 5C 5D 5E` = `2A 3E 28 34 35` → SHA-256 → 8 premiers octets → `59D64045A4873356`.

**Pièges** : `ilspycmd` inutilisable ; opcodes `ldelema`(0x8f)/`stind.i1`(0x52) à décoder à la main ; les 6 AssemblyRef visent .NET 10.

## Vérification

Pas de runtime .NET 10 ni Wine sur la machine : preuve faite avec `dotnet` 8 sur une **copie temporaire** de la DLL dont les AssemblyRef passent de 10.0.0.0 à 8.0.0.0 (l'original n'est pas modifié ; `--check` du solveur le fait automatiquement). Le lanceur natif `MyCrackme.exe` n'a pas été exécuté.

```text
$ python3 tools/wrestlemantuck-solve.py --check
user=petik serial=59D64045A4873356
Username: Serial: Access Granted

# KO (serial 0000000000000000, ou user « abc ») : Access Denied
```

## Notes

- Pas de GDB / x64dbg / IDA utilisés : reverse 100 % statique (IL).
- Le `.exe` natif liste des outils d'analyse à détecter ; la logique de check est entièrement dans la DLL.
