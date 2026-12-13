# arshi's arshi.exe V2

| | |
|---|---|
| **ID** | [`6b181d552c7537120cbe9101`](https://crackmes.one/crackme/6b181d552c7537120cbe9101) |
| **Auteur (site)** | arshi |
| **Auteur (local)** | arshi |
| **SHA-256** | `ea0ed1ea499273b595778ccd023fbd5948f735c7cb57408b6fb581a9bbb16b77` |

## Origine

- Page : https://crackmes.one/crackme/6b181d552c7537120cbe9101
- Download : https://crackmes.one/download/crackme/6b181d552c7537120cbe9101
- ZIP password : `crackmes.one`

Voir [`ORIGIN.yml`](ORIGIN.yml).

## Contenu

```
original/   # binaire d'origine
analysis/   # IDA, screenshots
tools/      # solveur, recon
```

## Status

- [x] reverse (partiel — gate + flow, VM finale ouverte)
- [ ] write-up (solved)
- [ ] solveur (`--check` Windows natif)

## Session reverse (2026-12-13)

- Binaire réel : extraire `arshi.exe` depuis `original/arshi.zip` (mot de passe site).
- Objectif crackmes.one : passphrase qui affiche **Access Granted** (chaîne XOR-décodée en cas de succès dans `sub_140147140`).
- `original/arshi.txt` = empreintes **du fichier exe**, pas de la solution.
- Découvertes détaillées : [`analysis/NOTES.md`](analysis/NOTES.md).
- Recon du gate de forme : `python3 tools/arshi-v2-check183140.py --decoy` · test : `python3 tools/arshi-v2-check183140.py '…'`.
- **Bloqueur actuel** : obfuscation VM + échec Wine ; validation live à faire sous Windows (ou émulation plus complète).
