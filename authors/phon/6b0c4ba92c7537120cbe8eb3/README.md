# Phon's CrackMe

| | |
|---|---|
| **ID** | [`6b0c4ba92c7537120cbe8eb3`](https://crackmes.one/crackme/6b0c4ba92c7537120cbe8eb3) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Phon (local : `phon`) |
| **Plateforme** | .NET 11 (IL, console, « CSharpShell » Android), `CrackMe.exe` PE32 |
| **SHA-256** | `ab67b714816d42f264b992e0c4a0ca19455e1cb2913dd6b742dac3545b9ef664` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/CrackMe.exe` | binaire d'origine (non modifié) |
| `analysis/src/` | décompilation `ilspycmd -p` (`CrackMe/Program.cs`) |
| `analysis/data.jkp.sample` | `data.jkp` généré lors de ma vérification (mdp `833366703`) |
| `tools/phon-solve.py` | déchiffre `data.jkp` → mot de passe |

## Réponse

Le mot de passe **n'est pas fixe** : à la première exécution, le crackme tire 8 à 25 chiffres au hasard et les range chiffrés dans `data.jkp`. La réponse = déchiffrer ce `data.jkp` (la clé ne dépend que du SHA-256 de `CrackMe.exe`).

```bash
python3 -I tools/phon-solve.py --exe original/CrackMe.exe --jkp <dossier-d-exécution>/data.jkp
# -q : n'affiche que le mot de passe
```

Pas de champ user/login (donc pas de `petik` ici). Exemple sur mon `data.jkp` : `833366703`.

## Premier regard

- `file` : PE32 .NET ; `strings` : `data.jkp`, `Pbkdf2`, `ChaCha20Poly1305`, textes russes, chemin Android `/storage/emulated/0/CSharpShell/…`.
- La chaîne hex de 64 caractères `4866C8CB…` dans `strings` est juste un nom de champ généré par le compilateur (`<PrivateImplementationDetails>`), pas une clé : piège sans intérêt.
- Référence `System.Console 11.0.0.0` : il faut un runtime .NET 11 pour le lancer (installé sous `/tmp` via `dotnet-install.sh --channel 11.0 --quality preview`, avec un `CrackMe.runtimeconfig.json` posé sur une **copie** de l'exe).

## Flow

1. Anti-debug trivial : `Debugger.IsAttached`.
2. Cherche `data.jkp` à côté de l'exe ; absent → `GenerateDataJkp` le crée.
3. `fileHash = SHA256(CrackMe.exe)` ; déchiffre `data.jkp` (`DecryptJkpCascade`).
4. Lit le mot de passe saisi, compare en `FixedTimeEquals` au clair.

## Comment on trouve

Ancrage : `ilspycmd -p -o analysis/src original/CrackMe.exe` → `CrackMe/Program.cs` (l'alias `decompiledotnet` n'était pas dispo en shell non interactif).

`GenerateDataJkp` écrit, dans l'ordre : `salt(16) | nonceChaCha(12) | tagChaCha(16) | nonceAES(12) | tagAES(16) | ciphertext`. Avec :

```
k = PBKDF2-HMAC-SHA256(SHA256(exe), salt, 100000 it, 64 octets)
inner = AES-GCM(k[32:64], nonceAES).encrypt(mdp)
ct    = ChaCha20-Poly1305(k[0:32], nonceChaCha).encrypt(inner)
```

`DecryptJkpCascade` est l'inverse (offsets 0/16/28/44/56/72 dans le blob). Le mot de passe est donc récupérable sans debugger : tout ce qui entre dans la clé (le hash de l'exe) est public. Le solveur reproduit exactement ces tranches avec `cryptography` (`ChaCha20Poly1305`, `AESGCM`), tag concaténé à la fin du ciphertext comme l'attend la lib.

Piège : le hash porte sur le fichier exact ; modifier/patcher `CrackMe.exe` change la clé et déclenche « Нарушена целостность файлов » (`CryptographicException`). D'où la règle de ne jamais toucher `original/` (j'ai travaillé sur une copie octet-identique, SHA vérifié).

## Vérification

Sur la copie (`/tmp/ph`), runtime .NET 11 :

```bash
echo 123 | dotnet CrackMe.exe          # génère data.jkp, KO : « [-] Неверный пароль » (rouge)
python3 -I tools/phon-solve.py -q --exe original/CrackMe.exe --jkp /tmp/ph/data.jkp   # 833366703
echo 833366703 | dotnet CrackMe.exe    # « [+] Доступ разрешен! Пароль верный. » (vert)
echo 0000 | dotnet CrackMe.exe         # KO
```

Le cas OK et les cas KO ont bien été observés. Pas de GDB, pas de debug live (analyse statique + exécution).

## Notes

- Le crackme n'a pas de solution universelle : chaque `data.jkp` a son mot de passe, d'où un « keygen inverse » plutôt qu'une chaîne fixe.
- Sous Wine il faudrait aussi un runtime .NET 11 ; je n'ai pas utilisé Wine.
