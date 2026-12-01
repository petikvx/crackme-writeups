# karity

Auteur local : **`karity`** (site : [karity](https://crackmes.one/user/karity)).

Voir [`author.yml`](author.yml) · [`catalog.yml`](catalog.yml) (id ↔ sha256).

## Progression

| # | Titre | ID | Plateforme | Solution |
|---|---|---|---|---|
| 1 | [karity's karity](6a37ceb1a4b247348ae80637/) | [`6a37ceb1…`](https://crackmes.one/crackme/6a37ceb1a4b247348ae80637) | Windows PE64 C++ MinGW | mat en 3 (blancs) : `petik__f7h6e6g8h6f7!` (7 car. libres + `f7h6 e6g8 h6f7` + 1 libre) |
| 2 | [karity's karity (I)](6a5b40e5a27dfa335e4c85b0/) | [`6a5b40e5…`](https://crackmes.one/crackme/6a5b40e5a27dfa335e4c85b0) | Windows PE64 C++ MinGW (en-tête corrompu) | `KARITY{fAke_aP1_n0_1dA!}` (IAT hookée, XOR chaîné 24 octets) |
| 3 | [karity's karity (A)](6a103d3fd7ff92e1214c0190/) | [`6a103d3f…`](https://crackmes.one/crackme/6a103d3fd7ff92e1214c0190) | Windows PE64 C++ MSVC | `d*4iWz,FkO%wTst-hN\|Af\Ob'1d`u` (29 car., 4 CRC32 init 0 sur fenêtres, z3) |
| 4 | [karity's karity (F)](6a3ab0ed6840520e01b21f4b/) | [`6a3ab0ed…`](https://crackmes.one/crackme/6a3ab0ed6840520e01b21f4b) | Windows PE64 C MinGW | `KARITY{1nv3rt_th3_n0rm_fl0w!!}` (30 car., « réseau neuronal » 5 rounds mod 256, inversion + système linéaire mod 256) |
| 5 | [karity's karity (H)](6a4e2253c630e9c9509785ca/) | [`6a4e2253…`](https://crackmes.one/crackme/6a4e2253c630e9c9509785ca) | Windows PE64 C++ MinGW | `KARITY{phase_cancel}` (code `800,137` : annulation de bruit sur blob audio KAUD → WAV parlé → flag, SHA-256) |
