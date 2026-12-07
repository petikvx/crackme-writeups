# cyyier — Pa Coffee Maze

| | |
|---|---|
| **ID** | [`6b156e9e4ab951a9999dabd2`](https://crackmes.one/crackme/6b156e9e4ab951a9999dabd2) |
| **Plateforme** | Linux ELF x86-64 (Pa → LLVM -O2, strippé) |
| **Difficulté** | 3.0 |
| **Statut** | solved |

## Réponse

```
./coffee_maze-linux-x86_64 --p1 482917 --p2 274819305 --p3 4F8C2A19E07B3D51 --p4 A3F1BC427
WINNER:PA2026-8D3F-C91A | ...   (exit 0 = authentique)
```

Solveur : `python3 tools/solve.py --check original/coffee_maze-linux-x86_64`

## Principe

`K0 = blake3("pa-coffee-maze-v2|p1|p2|p3|p4")` alimente un labyrinthe mémoire (6 couches × 14,5 M étapes sur 16 Mo, ~4-6 s), puis un MAC BLAKE3 à clé sur un chiffré. Mauvaise entrée → code WINNER **leurre** avec exit 2 ; bonne entrée → déchiffrement et exit 0. Aucun contrôle partiel : chaque sous-puzzle doit être résolu à part. L'auteur publie le source (`challenge.pa`) sur github.com/palang-dev/pa, ce qui confirme les fonctions ci-dessous.

## Comment on trouve chaque partie

- **P2** (`--p2-spec`) : trouver x ∈ [1e8, 3e8) avec `p2_digest(x) == 7714569872035008102` (12 rounds xorshift-multiply + accumulateur FNV/rotation). Brute force C OpenMP : < 1 s → **274819305**.
- **P3** (`--p3-spec`) : `p3_forward` = 24 rounds de xor-constante, rotl 7, multiplication impaire, xorshift >>23, addition, xorshift <<19 : tout est inversible mod 2^64 (inverse modulaire par Newton, xorshift inversé par itération). Inversion directe de la cible 484929294128413283 → **4F8C2A19E07B3D51**.
- **P4** (`--p4-spec`) : subset-sum mod 2^64 sur 36 poids → meet-in-the-middle 2 × 2^18 (table triée + recherche binaire) → masque **A3F1BC427**.
- **P1** (`--diag`, 2880 échantillons signés) : 6 salves séparées par du silence. Un spectrogramme à fenêtres de 40 échantillons sur 7 bandes équidistantes (0,076 → 0,453 cycle/échantillon) dessine un bitmap de 7 lignes où on lit les chiffres **482917** (affiché par le solveur). La lecture a été recoupée avec la solution publiée dans l'issue #1 du dépôt de l'auteur, puis confirmée par l'exit 0 du binaire.

## Vérification

Binaire d'origine, natif : `exit=0`, flag `WINNER:PA2026-8D3F-C91A` (les entrées fausses donnent un autre code et exit 2).
