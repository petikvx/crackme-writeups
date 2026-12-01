# Desync's C# .NET Extended Obfuscation & Protection

| | |
|---|---|
| **ID** | [`6a2c24c78a86e4c2c552541a`](https://crackmes.one/crackme/6a2c24c78a86e4c2c552541a) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Desync |
| **Plateforme** | Windows PE32, .NET Framework (console côté loader, WinForms côté crackme) |
| **SHA-256** | `f6469b1c98d98e41aa027fb7370935131583f4fed961bfbccae27302802b476c` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/CrackMes_protected.exe` | binaire d'origine (non modifié) |
| `tools/desync-unpack.py` | déballe le loader « NSH3 » : récupère l'assembly interne, rejoue les patchs IL et le dé-XOR des chaînes |
| `tools/desync-solve.py` | donne la réponse ; `--check` la revalide depuis l'exe d'origine |
| `analysis/source/Form1-restored.cs` | décompilation (ilspycmd) de l'assembly interne restaurée |

## Réponse

Pas de nom d'utilisateur : un seul champ « Password ».

**`crackedatfortnite`**

```bash
python3 -I tools/desync-solve.py          # affiche le mot de passe
python3 -I tools/desync-solve.py --check  # déballe l'exe d'origine et retrouve le littéral
```

## Premier regard

- `file` : PE32 .NET (console). `strings` : du bruit (hashes hex = champs `__StaticArrayInitTypeSize`), `HMACSHA512`, `Rfc2898DeriveBytes`, `WriteProcessMemory`… et des chaînes XOR-ées (`DS()`).
- `ilspycmd -p` donne une seule classe `Xr.A` de 1850 lignes : ce n'est **pas** le crackme mais un **loader/protecteur** (anti-debug, `nsr.dll` natif, etc.). Le vrai crackme est ailleurs.
- Fin du fichier : trailer de 32 octets, magie `NSHD3END` → un payload est collé après le PE.

## Flow

1. `Lx` lit le trailer, extrait une DLL native (`nsr.dll`, 99 840 octets) dans `%TEMP%` et la charge (anti-dump / anti-debug / effacement des en-têtes).
2. `Rx` découpe le « package » (`NSH3`, 5 236 octets) juste après la DLL.
3. `Dp` / `Pp` déchiffrent le package → assembly .NET interne.
4. `Ex` fait `Assembly.Load(byte[])`, puis **réécrit les corps IL** (ils sont vides sur disque) et dé-XOR les chaînes, et appelle l'`EntryPoint` via `DynamicMethod`.
5. Le WinForms interne compare le textbox à un littéral.

## Comment on trouve

**Ancrage** : `ilspycmd -p -o /tmp/dsrc original/CrackMes_protected.exe` → `Xr/A.cs`, fonctions `Lx` (l.571), `Rx` (l.673), `Dp` (l.712), `Pp`, `Ex` (l.877), `Jx`, `Ux`.

**Trailer** (`-32` octets, `NSHD3END`) : `int n1, n2, n3, n4, long off` → ici `n1=0x18600` (DLL), `n2=0`, `n3=0x1474` (package), `off=0x9000` (fin du PE). Le package est à `off+n1+n2`. La magie est stockée chiffrée (`DS`: `b ^ 122 ^ (i*3)`), d'où l'absence de `NSHD3END` dans `strings` du loader.

**Clé = le loader lui-même** : `loaderHash = SHA256(fichier[0:off])`. Tout se dérive de là, donc le déballage est faisable **sans exécuter** le binaire :

1. Package : `NSH3`, `ver=3`, tailles, `base(32)`, 3 sels, 4 blobs (`Ob` = XOR avec `loaderHash` et `(i*3+85)`), SHA-256 attendu, HMAC-SHA512, ciphertext.
2. Contrôle d'intégrité : `HMAC-SHA512(blob3 déobfusqué, ciphertext) == mac`.
3. Trois paires (clé, IV) via un PBKDF2-HMAC-SHA256 maison (`Dk`, 60 000 itérations, bloc 1 et 2 → 48 octets) avec `base‖hash`, `base‖reverse(hash)` et `base⊕hash`.
4. Pelage dans l'ordre : AES-CBC(k3) → Feistel inverse 20 rounds (`Fd`) → AES-CBC(k2) → dé-permutation Fisher-Yates (`Bu`, seed = `System.Random` de `SHA256(blob1)[0:4]` — il a fallu réimplémenter le PRNG Knuth de .NET en Python) → AES-CBC(k1) → XOR à chaînage (`Au`) → Deflate.
5. Résultat : `[taille][assembly][table patchs IL][blob chaînes]`, SHA-256 de l'assembly = valeur stockée ✔ (preuve que toute la chaîne est correcte).

**Piège : l'assembly est creuse.** Décompilée telle quelle, chaque méthode donne `Invalid MethodBodyBlock: Invalid method header: 0x00` : les corps IL sont effacés. `Jx` les réécrit via `WriteProcessMemory` aux offsets `(token, offset, len, octets)` de la table de patchs, et `Ux` dé-XOR une zone (`rv`, `sz`, clé 32 octets, octet 0 intact) qui contient les chaînes. `desync-unpack.py:restore()` rejoue ces deux étapes sur le fichier (le `HINSTANCE` d'un `Assembly.Load(byte[])` est en layout fichier, donc offsets = offsets fichier).

**Lecture du crackme interne** (`analysis/source/Form1-restored.cs`) :

```csharp
private void _11d3f675ff96b(object s, EventArgs e) {   // clic sur "Login"
    if (textBox1.Text == "crackedatfortnite") MessageBox.Show("Correct, you are very smart!!!");
    else MessageBox.Show("Wrong!");
}
```

Comparaison de chaîne directe, sans transformation. Le littéral n'apparaît ni dans le PE déballé brut (chaînes XOR-ées) ni dans l'exe d'origine : seul `restore()` le fait réapparaître (`--check` vérifie exactement cela).

## Vérification

- `python3 -I tools/desync-solve.py --check` → littéral restauré présent, absent du PE brut, code retour 0.
- Intégrité du déballage : HMAC-SHA512 du package + SHA-256 de l'assembly interne concordent avec les valeurs stockées dans l'exe d'origine (un seul octet faux dans la chaîne crypto les ferait échouer ; KO naturel).
- **Limite honnête** : pas de preuve *live* — la machine d'analyse n'a ni Wine ni Mono (WinForms + `nsr.dll` + `WriteProcessMemory` ne tournent pas sous `dotnet` Linux), donc la boîte « Correct, you are very smart!!! » n'a pas été observée en exécutant l'exe. La preuve est statique mais vérifiée cryptographiquement.

## Notes

- Aucune session GDB / x64dbg : reverse 100 % statique.
- `original/` jamais modifié (SHA-256 inchangé) ; l'assembly restaurée reste en `/tmp` / `analysis/source/` (seul le `.cs` est conservé).
- Ce n'est pas un mot de passe « calculé » : toute la difficulté est dans la protection, pas dans le prédicat.
