# FTSyxcal's FTSyxcals Basic CrackMe C# Version

| | |
|---|---|
| **ID** | [`69e54087643676f8bb961d69`](https://crackmes.one/crackme/69e54087643676f8bb961d69) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | FTSyxcal |
| **Plateforme** | .NET 8 (x86/AnyCPU `.dll` + apphost `.exe` x64), protégé par une VM « SolasVirt » |
| **SHA-256 (zip)** | `7e7c0010914111085e00578b5f4f3b0553e41e32e7b0d4abb431eb7f0d59c1c0` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/FTSyxcals_Basic_CrackMe_C_Version.zip` | archive d'origine (mot de passe `crackmes.one`) |
| `tools/ftsyxcal-solve.py` | affiche les credentials ; `--check` lance le crackme d'origine via `dotnet` |
| `tools/trace-harness.cs` | harnais C# qui injecte le runtime VM instrumenté |
| `tools/vm-trace-patch.txt` | patch de log appliqué au runtime décompilé |

## Réponse

| Champ | Valeur |
|---|---|
| Username | `FTSyxcals basic crack meeee` (fixe) |
| Serial | `ZnRzeXhjYWxzYmFzaWNjcmFja21` |
| Flag affiché | `FTSyxcal{{Y0u_F0und_Th3_K3y}}` |

Pas de keygen : les deux valeurs sont des **littéraux** ; `petik` n'est pas accepté (le username doit être exactement la chaîne ci-dessus).

```bash
python3 -I tools/ftsyxcal-solve.py          # user + serial
python3 -I tools/ftsyxcal-solve.py --check  # → OK (SUCCESS + flag)
```

## Premier regard

- Le zip contient `FTSyxcalBasicCrackMe.dll` (4 Mo, .NET 8), l'apphost `.exe`, `SLVM.Runtime.dll` (natif, non utilisé par le chemin managé) + json.
- `ilspycmd` sur la dll : `Program.Main` et `ValidateCredentials` ne sont que des coquilles remplies de junk code (`"SOLASONTOP"+"_0_10"`, `& 0xF0F0F0F`, `Math.Sin`…) qui finissent par `Manager2888.R(1, [username, serialKey])`.
- `Manager2888` charge des assemblies embarquées (ressources aux noms aléatoires : `SolasVirt.Core`, `SolasC.Compiler`, `SolasC.Runtime`, `SolasVirt.Runtime`) et appelle `VMInterpreter.Run(methodId, args)` : le bytecode du prédicat est virtualisé. ~700 ressources leurres.
- Aucun `strings` utile : les valeurs comparées sont dans le bytecode VM chiffré.

## Flow

1. Lecture du username, puis du serial (console).
2. `ValidateCredentials` → VM méthode n°1 → bool.
3. Succès : bannière + flag ; sinon « ACCESS DENIED » (puis `Console.ReadKey`, qui plante si stdin est redirigé — sans importance).

## Comment on trouve

Décompiler la VM à la main n'est pas nécessaire : le bytecode finit par appeler des méthodes .NET **via réflexion** (`VMInterpreter.ExecuteCall`), donc il suffit de logguer ces appels.

1. Extraire la ressource `hu84qh3N…` (= `SolasVirt.Runtime.dll`) et les 3 autres DLL embarquées, décompiler avec `ilspycmd -p`.
2. Recompiler le runtime avec un log dans `ExecuteCall` (voir `tools/vm-trace-patch.txt`) : `[CALL] Type::Method(args) -> résultat`.
3. Harnais (`tools/trace-harness.cs`) : charge la dll du crackme, force le cctor de `Manager2888`, remplace ses champs privés `_r`/`_a` par le `Run` du runtime patché, puis invoque `Program.ValidateCredentials(user, serial)` par réflexion.
4. Résultat de la trace :

```text
$ harness petik 1234
[CALL] System.String::Equals('petik', 'FTSyxcals basic crack meeee', 'Ordinal') -> 'False'
$ harness "FTSyxcals basic crack meeee" 1234
[CALL] String::Equals('FTSyxcals basic crack meeee', 'FTSyxcals basic crack meeee', 'Ordinal') -> 'True'
[CALL] String::Equals('1234', 'ZnRzeXhjYWxzYmFzaWNjcmFja21', 'Ordinal') -> 'False'
$ harness "FTSyxcals basic crack meeee" ZnRzeXhjYWxzYmFzaWNjcmFja21
… -> 'True' / 'True'  → RESULT=True
```

Le prédicat est donc `user == "FTSyxcals basic crack meeee" && serial == "ZnRzeXhjYWxzYmFzaWNjcmFja21"` (`string.Equals`, Ordinal, court-circuit : le serial n'est comparé que si le user est bon — d'où deux passes dans la trace).

### Pièges

- Le serial ressemble à du base64 de `ftsyxcalsbasiccrackm…` mais **il est tronqué** (27 car., non décodable) : il faut le saisir tel quel, pas le « corriger » en `…crackme`.
- Le runtime décompilé ne compile pas tel quel (`RefSafetyRules`, cast `VOpcode`→`int`, références aux 3 autres DLL embarquées).
- Pas de GDB / x64dbg / IDA : analyse statique .NET + trace réflexion.

## Vérification (binaire d'origine, `dotnet FTSyxcalBasicCrackMe.dll`, stdin)

| Cas | Résultat |
|---|---|
| `FTSyxcals basic crack meeee` / `ZnRzeXhjYWxzYmFzaWNjcmFja21` | **SUCCESS**, `Flag: FTSyxcal{{Y0u_F0und_Th3_K3y}}` |
| `petik` / `1234` (`--check --user petik`) | ACCESS DENIED |
| bon user / `1234` | ACCESS DENIED |

(`ftsyxcal-solve.py --check` extrait le zip dans un répertoire temporaire ; `original/` n'est pas modifié.)

## Notes

- Après le message, `Console.ReadKey` lève une exception si stdin n'est pas un terminal : sans rapport avec la validation.
- Le username `petik` ne peut pas être utilisé ici (contrainte du binaire).
