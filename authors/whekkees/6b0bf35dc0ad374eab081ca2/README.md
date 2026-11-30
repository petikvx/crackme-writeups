# whekkees's simple crackme by whekees

| | |
|---|---|
| **ID** | [`6b0bf35dc0ad374eab081ca2`](https://crackmes.one/crackme/6b0bf35dc0ad374eab081ca2) · [`ORIGIN.yml`](ORIGIN.yml) |
| **Auteur** | whekkees |
| **Plateforme** | Linux x86-64, ELF PIE, Rust, non strippé |
| **SHA-256** | `cb8b6829e16fb54eeec4d2a1ca7dac7e2ddb2e55e697b6b442c01cb28a97a14b` |

| Dossier | Contenu |
|---|---|
| `original/whekkees_crackme` | binaire d'origine (non modifié, non exécutable : `chmod +x` sur une copie) |
| `tools/whekkees-solve.py` | solveur / vérificateur |

## Réponse

Mot de passe : **`whekkees`** (pas de username, donc pas d'exemple `petik`).

```bash
python3 -I tools/whekkees-solve.py -q
python3 -I tools/whekkees-solve.py --check /tmp/copie_exécutable
```

## Premier regard

- `file` : ELF 64-bit PIE, dynamique, `not stripped` ; les symboles Rust mangled (`…whekkees_crackme4main`) trahissent le langage.
- `strings` : `Please enter password: `, `Acess granted` / `Acess denied` (typo de l'auteur), le reste est le runtime Rust (std, gimli, rustc_demangle) : bruit.

## Flow

`main` (`0x15780`) affiche l'invite, lit une ligne sur stdin, la **trim** (début et fin), puis vérifie que la longueur vaut 8 et que les 8 octets égalent une constante.

## Comment on trouve

Ancrage : `nm original/whekkees_crackme | grep 4main` → `_RNvCsaBjHpSDoDOT_16whekkees_crackme4main` à `0x15780`, puis `objdump -d -M intel --start-address=0x15780 --stop-address=0x15bf0`.

1. Le gros bloc de `0x15840` à `0x15a8e` est l'inlining de `str::trim` : décodage UTF-8 à la main, test des espaces Unicode (`0x9..0xD`, `0x20`, `0x85`, `0x1680`, `0x3000`, table pour `0x2000..`). Rien d'intéressant, piège de lecture.
2. À la fin du trim, `rdi` = longueur utile :
```asm
15a91: cmp  rdi,0x8                 ; len == 8 ?
15a95: jne  15ac7                   ; sinon "Acess denied"
15a97: movabs rdx,0x7365656b6b656877
15aa3: cmp  QWORD PTR [rax+rcx*1],rdx   ; 8 octets de l'entrée vs constante
15aa7: sete sil                         ; 1 => granted (len 0x19+2), 0 => denied (0x19)
```
3. Décodage de l'immediate u64 little-endian : `77 68 65 6b 6b 65 65 73` = `w h e k k e e s` → **`whekkees`** (le pseudo de l'auteur).
4. Le `lea rsi,[rsi*2+0x19]` sélectionne la longueur du message : 0x19 octets pour « Acess denied », 0x1b pour « Acess granted » (même chaîne contiguë en `.rodata`, deux pointeurs).

Analyse 100 % statique (objdump) ; pas de GDB ni d'IDA.

## Vérification

```text
$ cp original/whekkees_crackme /tmp/wk/c && chmod +x /tmp/wk/c
$ echo whekkees | /tmp/wk/c
Please enter password: Acess granted
$ echo petik | /tmp/wk/c
Please enter password: Acess denied
```
`python3 -I tools/whekkees-solve.py --check /tmp/wk/c` confirme les deux cas.

## Notes

- Le trim implique que `  whekkees  ` passe aussi ; la longueur de 8 s'applique après trim.
- Le binaire d'origine n'a pas le bit exécutable : travailler sur une copie.
