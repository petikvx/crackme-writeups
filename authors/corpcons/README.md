# corpcons

Auteur local : **`corpcons`** (site : [CorpCons](https://crackmes.one/user/CorpCons)).

Voir [`author.yml`](author.yml) · [`catalog.yml`](catalog.yml) (id ↔ sha256).

## Progression

| # | Titre | ID | Plateforme | Solution |
|---|---|---|---|---|
| 1 | [CorpCons's EasyVM](69723bb7d735cd51e7a1aa78/) | [`69723bb7d7…`](https://crackmes.one/crackme/69723bb7d735cd51e7a1aa78) | Windows PE64 C++ (MSVC) | clé 10 car. : `k0+k1+k2+k3+k4+k6-k5 ≡ 0x61 (mod 256)` ; ex. `petik0t_42` (pas de user) |
| 2 | [CorpCons's CrackMePlease](69723a0e9bf7b8997653a68b/) | [`69723a0e9b…`](https://crackmes.one/crackme/69723a0e9bf7b8997653a68b) | Windows PE64 C++ (MSVC, Debug) | password `58040d5b5c` = `unhex(cryptedkey) XOR SHA-256(.text)` (auto-hash du binaire ; pas de user) |
