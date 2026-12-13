# NOTES — arshi.exe V2 (`6b181d552c7537120cbe9101`)

État : **en cours** (format gate compris ; succès final encore ouvert).

## Premier regard

- ZIP crackmes.one → `original/arshi.exe` (PE32+ x64, console, ~5.5 MiB décompressé).
- `original/arshi.txt` : **SHA-256 / MD5 / SHA-1 de `arshi.exe` lui-même** (intégrité), **pas** le hash de la passphrase.
  - SHA-256 exe : `3f17ce8f511e28922ed7373b821114c59085b77693227f51c8a4860d5e20c1cc`
  - MD5 exe : `dd54565f7cc62bbc00c47056cc24ce69`
- Prompt (decode `sub_140142530` / `byte_140504140`) : `Passphrase - ` (13 caractères).
- Entrée : console ou ligne de commande `--key <texte>` (`sub_140142180`, option après `--key` + espace/tab).
- OEP : `0x1401485c0` → corps principal `sub_1401483F0`.

## Comportement Windows (retours utilisateur)

- **`arshi.exe` sans argument** → aussi **`0xC0000005`** (`-1073741819`) : le plantage est **général**, pas lié à `--key` ni à la phrase saisie.
- Tant que ce crash persiste, **aucun test de passphrase sur machine locale n’est interprétable** ; il faut l’**offset fautif** (Event Viewer / WinDbg) ou continuer en **100 % statique**.
- Binaire attendu : **5 803 008** octets · SHA-256 `3f17ce8f…` (voir `arshi.txt`).
- Piste technique : binaire fortement obfusqué (SEH / « sauts » illégaux, tables dans `.text`) — possible incompatibilité CPU (AVX/TSX) ou image corrompue si hash ≠.
- **Intégrité confirmée (petik, 2026-12-13)** : 5 803 008 octets · SHA-256 OK · `AMD64` — le crash n’est pas un faux fichier.
- Démarrage : fingerprint `sub_140142120` (anti-debug PEB/ntdll, `NtGetContextThread`, `RDTSC`, test **AVX/AVX2** + `_mm_crc32_u64` dans `sub_140142020`) **avant** le prompt. Détail fautif = offset Event Viewer / WinDbg.
- **Event 1000 (petik)** : `Exception code 0xc0000005`, **module `ntdll.dll` 10.0.19041.2788**, **`Fault offset 0x30ee8`** (relatif à ntdll, pas à `arshi.exe`). Cause fréquente : corruption de pile / guard page, ou syscall ntdll avec état incohérent après obfuscation.
- Test harness : `python3 tools/patch-stack-reserve.py` → `analysis/arshi.stack8m.exe` (stack reserve 8 MiB). Ne modifie pas la logique du crackme.
- **`arshi.stack8m.exe`** chez petik : toujours `0xC0000005` → la pile seule ne suffit pas.
- Harness #2 : `python3 tools/patch-skip-fingerprint.py` → `analysis/arshi.skipfp.exe` (NOP du `call sub_140142120` à `0x140148411`). **Recherche uniquement** pour localiser le crash.

- Mauvaise passphrase : **souvent aucune ligne imprimée** (buffer message vide puis `sub_140141FC0` avec longueur 0) — vérifier `echo %ERRORLEVEL%` (1 = échec attendu si succès = 0).
- Les candidats `ARSHI-V2-DEC-…!!!` et `ARSHI-V2-MIRAGE-…--` ont **échoué** (silence).
- Padding du bloc 67 octets : `edx` initial = `0xFFFFFFA5`, +`0x37` par octet au-delà de `len(pass)` (voir `tools/arshi-v2-expand.py`, asm `0x140148500`).
- **`echo %ERRORLEVEL%` = `-1073741819`** → `0xC0000005` **STATUS_ACCESS_VIOLATION** (crash), pas un simple « mauvais mot de passe ».
- **`unencryptable love` (18 car.)** provoque ce crash ici ; les phrases **34 car.** `ARSHI-V2-DEC-…` semblaient sortir sans crash (échec silencieux). Le bon format est probablement **34/36**, pas 18 nu.
- Vérifier l’exe : `certutil -hashfile arshi.exe SHA256` doit donner `3f17ce8f…` (voir `arshi.txt`).
- Piste 34 car. (espaces) : `ARSHI-V2-DEC-unencryptable love!!!` ou `ARSHI-V2-DEC unencryptable love!!!` (≠ la variante avec tirets seulement déjà testée).

## Anti-analyse / exécution

- **Wine** : crash/AV (`EXCEPTION_ACCESS_VIOLATION` vers `0x1401418FE`, SEH / stub .NET, stack overflow selon mode). Ne pas valider une passphrase uniquement sous Wine.
- `sub_140141AD0` : mélange fingerprint + PEB (`BeingDebugged`, `NtGlobalFlag`).
- `sub_1401418E0` : détection opcodes debug (INT3 `0xCC`, etc.).
- Résolution dynamique d’APIs par FNV-1a sur modules/exports (`sub_1401416F0` / `sub_140141810`), pas d’import table classique.

## Chaîne de vérification (statique, IDA MCP)

`sub_1401483F0` (résumé) :

1. Affiche le prompt (`sub_140141FC0` sur buffer décodé).
2. Lit la passphrase dans un buffer 256 octets (`sub_140142180` ou `sub_140142380`).
3. **`sub_140183140(pass, len, &mix)`** — garde-fou de **forme** ; si OK, `env ^= mix`.
4. Construit un bloc fixe **67** octets à partir de la passphrase (padding séquentiel `+55` au-delà de `len`).
5. État type ChaCha / custom rounds (`sub_1401485F0` sur `ymmword_14050C460/480`).
6. **`sub_140147B50`** : gros dispatcher VM (tables `qword_140504180`, hashes de contrôle).
7. **`sub_140147140`** : sortie XOR-décodée (16+ octets) + booléen succès ; affichage via `sub_140141FC0`.
8. Code de sortie process : `succès ? 0 : 1` (`return i ^ 1`).

### `sub_140183140` (reimplémenté dans `tools/arshi-v2-check183140.py`)

| Longueur | Condition | `mix` (xor environnement) |
|---:|---|---|
| **36** | Préfixe `ARSHI-V2-MIRAGE` (15 octets) **ou** hash final `v26 == 0xB33F58A7BFEAEAF5` | `fnv_lo ^ fnv_hi ^ 0xA551DEADC0DE0001` |
| **67** | 64 octets ASCII = constantes XOR `0x14050C420`/`440` + suffixe `AGE` | `^ 0xA551DEADC0DE0002` (**leurre**) |
| **34** | `A` en 0, `DEC` en positions 9–11 | `0xA551DEADC0DE0003` (**forme faible**, 22 octets libres ensuite) |

Décoy 67 (passes le gate, pas la vérité) :

```text
-MATRIX-TRAP-INSIIDE-ARSI-V2-MIRAND-I-TG0LLED-Y0U-WITH-A-FAKE-Z3AGE
```

Constantes XOR (clair) :

- `0x14050C420` → `-MATRIX-TRAP-INSIIDE-ARSI-V2-MIR`
- `0x14050C440` → `AND-I-TG0LLED-Y0U-WITH-A-FAKE-Z3`

Candidat thématique (passe le gate 34, pas encore vérifié nativement) :

`ARSHI-V2-DEC-unencryptable-love!!!` (34 car.)

## Outils locaux

- `tools/arshi-v2-check183140.py` — reproduit le gate `sub_140183140`.
- `tools/arshi-v2-unicorn-probe.py` — ébauche Unicorn (s’arrête sur instructions invalides / anti-vm) ; **non fiable** pour preuve.

## Suite

1. Poursuivre le port Python ou l’émulation ciblée de `sub_140147B50` / `sub_140147140`, **ou** preuve sur **Windows natif**.
2. Ne pas confondre messages / « succès » potentiellement XOR-fakés avant d’avoir le booléen final + sortie décodée avec la bonne clé.
3. Une fois la passphrase confirmée : solveur `--check` + write-up + index (`status: solved`).