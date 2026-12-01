# deo

Auteur local : **`deo`** (site : [deo](https://crackmes.one/user/deo)).

Voir [`author.yml`](author.yml) · [`catalog.yml`](catalog.yml).

## Progression

| # | Titre | ID | Plateforme | Solution |
|---|---|---|---|---|
| 1 | [DEOBF ME](6af9c31f2c7537120cbe8b07/) | [`6af9c31f…`](https://crackmes.one/crackme/6af9c31f2c7537120cbe8b07) | Windows PE64 MSVC, 10 Mo de code muté + stub packer | Pas de serial : blob chiffré du stub (RVA `0xa1c080`, 0x828 octets, xor/add rolling) localisé et déchiffré (`tools/deo-deobf-solve.py`) |
| 2 | [Low cortisol crack me](6a2546b9cfb8af60da6bf9ee/) | [`6a2546b9…`](https://crackmes.one/crackme/6a2546b9cfb8af60da6bf9ee) | Windows PE64 MSVC console | user `qP9xLz` / PIN `7184` / serial `m4X9-88wQ-1cZ5` (fixes, `petik` refusé) : shellcode RC4 → mini-VM inversée (`tools/deo-cortisol-solve.py`) |
