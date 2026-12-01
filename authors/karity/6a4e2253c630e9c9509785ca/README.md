# karity's karity (H) — annulation de bruit (« phase cancel »)

| | |
|---|---|
| **ID** | [`6a4e2253c630e9c9509785ca`](https://crackmes.one/crackme/6a4e2253c630e9c9509785ca) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | karity |
| **Plateforme** | Windows PE64 console, C++ MinGW (strippé), 1 733 720 octets |
| **SHA-256** | `ae2a700f11830bc6b94897253b63698056f4be359ef207183a2a80d0dfddd188` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/karity-crackme-H.exe` | binaire d'origine (non modifié) |
| `tools/karity-h-solve.py` | solveur : retrouve le code, régénère le WAV, vérifie le SHA-256 du flag |
| `analysis/karity-crackme-flag.wav` | WAV produit par le binaire avec le bon code (sous Wine) |
| `analysis/spectrogram-debut.png` | spectrogramme du WAV nettoyé (voix, harmoniques) |

## Réponse

1. Prompt `enter code:` → **`800,137`** (n'importe quel séparateur d'un caractère non blanc : `800,137`, `800;137`…).
2. Le binaire écrit `karity-crackme-flag.wav` (voix qui épelle le flag) puis demande `flag:` → **`KARITY{phase_cancel}`**.

```bash
python3 -I tools/karity-h-solve.py        # code + flag + vérif SHA-256
python3 -I tools/karity-h-solve.py -q     # 800,137 / KARITY{phase_cancel}
python3 -I tools/karity-h-solve.py --wav out.wav --check <wav du binaire>
printf '800,137\nKARITY{phase_cancel}\n' | xvfb-run -a wine64 original/karity-crackme-H.exe
```

Pas de user/login dans ce challenge (donc pas de `petik`).

## Premier regard

- `file` : PE32+ console x86-64. Strings utiles : `enter code: `, `%ld%*c%ld`, `karity-crackme-flag.wav`, `RIFF/WAVE/fmt /data`, `created karity-crackme-flag.wav.  flag: `, `Good!`/`Wrong!`, et dans `.rdata` (VA `0x140034140`…) une table SHA-256 (K constants) + la chaîne hex `b60a69d3…901e5`.
- Les fichiers `rb` sur soi-même (`argv[0]`) + magic `0x4455414b` (`"KAUD"`) : l'exe lit un **blob appendé** à la fin de lui-même.

## Flow

1. `fopen(self,"rb")`, `fseek` à `taille-0x18` : lecture d'un trailer de 24 octets `KAUD | sr=16000 | n=183496 | 4800 | taille=8n` (vérifie `taille == 8*n`, sinon `blob missing or corrupt`).
2. Charge deux tableaux `float32[n]` : **A** (référence) puis **B** (signal).
3. `printf("enter code: ")`, `scanf("%255s")`, puis `sscanf(buf,"%ld%*c%ld",&a,&b)` (sinon `Wrong!`).
4. Pour chaque `i` : `y = (B[i] + a/1000 · A[i-b]) · 6.0` (0 si `i-b` hors bornes), `s = clamp(lrintf(y·32767), -32768, 32767)`, écrit en PCM 16 bits mono 16 kHz dans le WAV.
5. `printf("created … flag: ")`, `scanf("%255s")`, SHA-256 de la saisie comparé à `b60a69d325b0…5901e5` → `Good!` / `Wrong!`.

Le code n'est **jamais vérifié** par le binaire : n'importe quel couple produit un WAV, mais seul le bon rend la voix audible ; le flag ne se trouve que dans le WAV.

## Comment on trouve

**Ancrage.** `objdump -d -M intel` (pas d'IDA/gdb disponibles ici) ; les `lea rcx,[rip+…]` vers `0x140034037` (`enter code:`) et `0x140034063` (`Wrong!`) mènent à `main`, `0x14003100d`…`0x140031390`.

**Lecture de la boucle (`0x140031180`–`0x1400311a5`)** :

```asm
cvtsi2sd xmm2,edi          ; a  (1er %ld)
divsd    xmm2,[0x140034260]; /1000.0
neg edx                    ; edx = -b (2e %ld)
...
cvtss2sd xmm1,[rbp+rax*4]  ; B[i]
test edx,edx / js zero     ; i-b < 0  -> terme 0
cmp  esi,edx / jle zero    ; i-b >= n -> terme 0
cvtss2sd xmm0,[rcx+rax*4]  ; A[i-b]   (rcx = A - b*4)
mulsd xmm0,xmm2            ; * a/1000
addsd xmm0,xmm1            ; + B[i]
mulsd xmm0,[0x140034268]   ; * 6.0
cvtsd2ss / mulss 32767.0 (0x140034270) / lrint / clamp ±
```

Donc le code = (gain `a`/1000, retard `b`) d'un **filtre d'annulation d'écho/bruit** : B contient la voix **plus** `-0.8·A` retardé de 137 échantillons.

**Décodage du blob (trailer en fin de fichier)** : `struct.unpack('<4sIIIQ', exe[-24:])` → `KAUD, 16000, 183496, 4800, 1467968 (=8·n)`. Les `8n` octets avant = A (n floats) puis B (n floats). B est nul les premières ms, A est du bruit blanc (σ≈0.43), B σ≈0.35.

**Retrouver (a, b) sans deviner** : corrélation croisée FFT de B avec A → pic unique à **b = 137** (−27 508 contre ≈250 pour le reste) ; régression `B[i] ≈ k·A[i-137]` → `k = -0.79999` → `a = +800` (le signe est inversé : on *ajoute* `0.8·A` pour annuler). Résidu σ 0.0078 → 0.0003 après le bon `a`.

**Piège de signe** : un premier essai avec `a = -800` renforce le bruit (WAV saturé, spectre plat) ; avec `800` le spectrogramme ([`analysis/spectrogram-debut.png`](analysis/spectrogram-debut.png)) montre quatre bouffées de voix harmoniques (silence entre, à ~0.5 s, 2–4 s, 5.2–7 s, 8.1–10.2 s).

**Transcription** : le WAV est de la parole. ASR local (`faster-whisper`, modèles `small.en` et `medium.en`, hors dépôt) : *« Flag, K-A-R-I-T-Y open brace, P-H-A-S-E underscore, C-A-N-C-E-L close brace »*. La casse n'est pas audible : on teste les variantes contre le SHA-256 du binaire → seule **`KARITY{phase_cancel}`** donne `b60a69d3…901e5`.

## Vérification

- Preuve live (Wine 64, `xvfb-run`), binaire d'origine :
  - `800,137` + `KARITY{phase_cancel}` → `enter code: created karity-crackme-flag.wav.  flag: Good!`
  - `800,137` + `KARITY{PHASE_CANCEL}` → `Wrong!` ; `1,2` + `KARITY{PHASE_CANCEL}` → `Wrong!`
  - `800 137` (espace) → `Wrong!` immédiat : `%255s` s'arrête au blanc, `sscanf` n'obtient que `800`.
- `tools/karity-h-solve.py --check` : le WAV régénéré diffère de celui du binaire de ≤ 1 LSB (arrondi float) — mêmes données audio.
- Wine affiche `failed to load syswow64\ntdll.dll` : bruit sans conséquence (prefix sans 32 bits).

## Notes

- Aucune session GDB / x64dbg : reverse statique (`objdump`) + exécution sous Wine pour la preuve.
- Le « code » n'est pas un secret vérifié mais un **paramètre de désembrouillage** ; le vrai check est le SHA-256 du flag.
- `original/` n'a pas été modifié ; le WAV de test a été généré dans un dossier temporaire puis copié sous `analysis/`.
