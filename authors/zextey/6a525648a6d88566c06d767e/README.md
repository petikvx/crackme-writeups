# Zextey's NeuroBoost Pro v1.0

| | |
|---|---|
| **ID** | [`6a525648a6d88566c06d767e`](https://crackmes.one/crackme/6a525648a6d88566c06d767e) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Zextey (local : `zextey`) |
| **Plateforme** | Windows, .NET (PE32, AnyCPU console), fortement obfusqué |
| **SHA-256** | `2f3a6255bb9edbb955f5a7c502f31a8d450606ff3c954df94da316e812c24cd7` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/NeuroBoost.exe` | binaire d'origine (non modifié) |
| `original/NeuroBoost-src/` | sortie `ilspycmd -p` (corps des helpers vides : obfuscateur) |
| `tools/neuroboost-solve.py` | solveur + `--check` contre le binaire d'origine |
| `tools/kernel32-shim.c` | stubs `kernel32/psapi/ntdll` pour lancer l'exe sous Linux (`dotnet` 8) |
| `tools/probe-harness.cs` | sonde par réflexion (lit la constante, teste `ReadEndpoint741`) |

## Réponse

Clé PRO (menu **6 — Activate PRO License**) : **`GOLD-CORE-BST4-99`** (insensible à la casse).

```bash
python3 -I tools/neuroboost-solve.py -q        # GOLD-CORE-BST4-99
python3 -I tools/neuroboost-solve.py --check   # lance le vrai exe
```

La clé ne dépend d'aucun nom d'utilisateur (donc pas d'exemple `petik`).

## Premier regard

- `file` : PE32 .NET (Mono/.Net assembly), console. `VS_VERSION_INFO` : `test_app_for_obf`.
- `strings` inutile : les chaînes sont chiffrées, les noms (`ActiveBatchHandler574`, `NbGQ`…) sont aléatoires, flux d'exécution aplati (`while(true)` + variable d'état), constantes masquées (`(0x366F9B ^ 0x25B4C4) + 6489835`).
- Menu : 1-2 gratuits, 3-5 « PRO », 6 = *Activate PRO License*, 7 = quitter. Message attendu : `Enter PRO License Key (Format: XXXX-XXXX-XXXX-XX)`.

## Flow

`Main` (`CachedCatalogSource305`) lit le choix (switch sur un hash de la chaîne tapée) → option 6 → saisie de la clé → `SharedTicketCache952.ReadEndpoint741(string)` → `true` : `LICENSE ACCEPTED. NEUROBOOST PRO ACTIVATED`, sinon `Invalid or corrupted cryptographic signature`.

## Comment on trouve

1. **Ancrage** : `ilspycmd -p -o original/NeuroBoost-src original/NeuroBoost.exe` (`decompiledotnet` absent de ce shell). Le seul endroit qui renvoie un booléen sur une chaîne est `Vertex.Content.Indexing.SharedTicketCache952.ReadEndpoint741` :

   ```csharp
   if (<est_vide>(input, ..) || input.Length != <17 masqué>) return false;
   Encoding enc = <get ASCII>;               // Entrynuk(...)
   string text  = input.ToUpper();           // d'où l'insensibilité à la casse
   string text2 = <base64>(enc.GetBytes(text));   // Registrygpt(byte[], ...)
   if (text2 == (string)_deferredRegistry847) { DefaultTenant243 = true; return true; }
   ```

   La « signature cryptographique » n'est donc qu'un **base64 de la clé en majuscules** comparé à une constante : aucun hash à casser.

2. **Constante** : `_deferredRegistry847` est calculée dans le constructeur statique, par un décrypteur de chaînes (`…SeJ.qLi(...)`) dont ilspy ne rend pas le corps. Plutôt que de porter le décrypteur, on lit le champ **par réflexion** (`tools/probe-harness.cs`, compilé avec `mcs.exe` de Mono lancé sous `dotnet`) :

   ```
   target=R09MRC1DT1JFLUJTVDQtOTk=
   $ echo R09MRC1DT1JFLUJTVDQtOTk= | base64 -d
   GOLD-CORE-BST4-99
   ```
   17 caractères = la contrainte de longueur.

3. **Confirmation de l'algorithme par comportement** (les corps des helpers ne sont pas lisibles) : `ReadEndpoint741("GOLD-CORE-BST4-99")` → `True`, `"gold-core-bst4-99"` → `True`, `"GOLD-CORE-BST4-98"` → `False`.

4. **Pièges** : (a) le message d'invite parle de `XXXX-XXXX-XXXX-XX` (14 car.) mais la vraie clé fait 17 car. et ne suit pas ce format ; (b) le texte de la console est colorié **caractère par caractère** (séquences ANSI `\e[38;2;r;g;bm`) : un `grep "LICENSE ACCEPTED"` brut échoue, il faut retirer les ANSI ; (c) l'exe appelle `kernel32` (`GetStdHandle`, `SetConsoleMode`…) dès le menu, d'où le shim.

## Vérification

Pas de Wine disponible sur cette machine : l'exe **d'origine** (copié dans un répertoire temporaire, `original/` non touché) a été exécuté avec le runtime .NET 8 + un `kernel32.dll.so` de stubs (`tools/kernel32-shim.c`) + un `NeuroBoost.runtimeconfig.json` :

```text
$ printf '6\ngold-core-bst4-99\n7\n' | dotnet NeuroBoost.exe
 Enter PRO License Key (Format: XXXX-XXXX-XXXX-XX):
 [V] LICENSE ACCEPTED. NEUROBOOST PRO ACTIVATED.

$ printf '6\nWRONG-KEY-0000-00\n' | dotnet NeuroBoost.exe
 [X] ERROR: Invalid or corrupted cryptographic signature.
```

`tools/neuroboost-solve.py --check` rejoue ces deux cas : `bonne clé : OK ; mauvaise clé rejetée : OK`. (Le plantage `Console.ReadKey` après l'acceptation vient de l'entrée redirigée, pas du crackme.)

## Notes

- Pas de GDB, pas de debugger live, pas d'IDA : reverse statique ilspy + sonde par réflexion.
- Les options 3-5 (priorité temps réel, affinité CPU, `NtSetTimerResolution`) ne sont que du décor une fois la licence acceptée.
