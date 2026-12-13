# nxp's NoMoreJokes

> **Origine** : [`ORIGIN.yml`](ORIGIN.yml) · [crackmes.one](https://crackmes.one/crackme/6b1dc215c0ad374eab0820f7) · id `6b1dc215c0ad374eab0820f7`

PE64 **console** MSVC (VS 2026 / linker 14.51). Thème « punchline » : 22 caractères à reconstituer à partir d’une table d’indices et d’un XOR.

| Fichier | Rôle |
|---|---|
| [`original/nmj.zip`](original/nmj.zip) | archive crackmes.one (`NMJ.exe`, `PLAY.txt`) |
| [`original/NMJ.exe`](original/NMJ.exe) | binaire extrait (même contenu que l’archive) |
| [`analysis/PLAY.txt`](analysis/PLAY.txt) | énoncé + indices auteur |
| [`tools/nomorejokes-solve.py`](tools/nomorejokes-solve.py) | flag / `--check` |

## Réponse

| | |
|---|---|
| **Flag** | `CMO{th3_cr0wd_w4s_1n_0n_1t}` |
| OK | `Exactly. Even the heckler knew it.` |
| KO | `Tough crowd.` |

```bash
python3 tools/nomorejokes-solve.py -q
# CMO{th3_cr0wd_w4s_1n_0n_1t}
printf '%s\n' 'CMO{th3_cr0wd_w4s_1n_0n_1t}' | xvfb-run -a wine original/NMJ.exe
# ou :
python3 tools/nomorejokes-solve.py --check
```

---

## 1. Premier regard

```text
NMJ.exe: PE32+ executable for MS Windows 6.00 (console), x86-64
ZIP     : original/nmj.zip (mot de passe crackmes.one)
sha256  : 05e9379fb74a08c173131641d30205511031198074ac480d1a0f5b2d931406e9  (archive)
```

```bash
strings -n 8 analysis/NMJ.exe | grep -E 'CMO|Punch|Tough|Exactly'
```

```text
Punchline (CMO{...}) >
Tough crowd.
Exactly. Even the heckler knew it.
```

`PLAY.txt` précise : 22 caractères **entre** les accolades, charset `[a-z0-9_]`, format de soumission `CMO{...}`.

---

## 2. Flow

1. Bannière + prompt `Punchline (CMO{...}) >`, lecture d’une ligne (libc++ `std::cin` / `getline`).
2. Filtre : longueur **27** (`CMO{` + 22 + `}`), préfixe dword `CMO{`, suffixe `}`.
3. Boucle `i = 0..21` : lit l’octet à la position `index[i] + 4` dans la chaîne, XOR avec `(3*i + 53)`, compare à un tableau de 22 octets en `.rdata`.
4. Succès → message « Exactly… » ; sinon « Tough crowd. »

La table `index[0..21]` n’est **pas** visible en clair dans le fichier sur disque au moment du check : un **callback TLS** la remplit au chargement du module (`DLL_PROCESS_ATTACH`).

---

## 3. Comment on trouve le punchline

### 3.1 Ancrage sur le check (IDA MCP / Hex-Rays)

Fonction logique du programme utilisateur : `sub_140003530` (appelée depuis le destructeur / cleanup du flux `main` iostream — chemin identifié via xrefs sur la chaîne du prompt @ `0x140022650`).

Extrait du prédicat (pseudo-code commenté) :

```c
// longueur totale == 27
if ( input.len == 27
  && *(DWORD*)input == 0x7B4F4D43   // "CMO{" little-endian
  && input[26] == '}' )
{
  for ( i = 0; i < 22; i++ )
  {
    pos = (unsigned char)index_table[i];          // @ dword_140034350 + i
    c   = input[pos + 4];                         // saute "CMO{"
    if ( (c ^ (3*i + 53)) != expected[i] )        // expected @ byte_140022638
      goto fail;
  }
  // OK
}
```

**Piège utile (indice 1)** : la première comparaison ne lit pas le 5ᵉ caractère de la ligne (`inner[0]`), mais `index[0] + 4` → ici `3 + 4 = 7`, soit le **4ᵉ** caractère *à l’intérieur* des accolades.

### 3.2 Table d’indices — callback TLS

Le répertoire **TLS** du PE pointe vers une fonction @ `0x1400015c0` (`TlsCallback_0`), enregistrée avant `main`.

```c
void TlsCallback_0(__int64 a1, int a2)
{
  if ( a2 == 1 )   // DLL_PROCESS_ATTACH
  {
    dword_140034350 = 34671107;
    dword_140034354 = 134287369;
    dword_140034358 = 235339791;
    dword_14003435C = 336397845;
    dword_140034360 = 68357125;
    word_140034364  = 4619;
  }
}
```

En interprétant ces entiers en **octets little-endian** (22 octets au total), on obtient la permutation :

```text
index[i] = [3, 10, 17, 2, 9, 16, 1, 8, 15, 0, 7, 14, 21, 6, 13, 20, 5, 12, 19, 4, 11, 18]
```

Sans exécuter le binaire (ou sans breakpoint au moment du prompt), `dword_140034350` en `.data` reste à zéro dans le fichier : d’où l’indice PLAY.txt sur les **TLS callbacks**.

Extraction reproductible depuis le PE (offsets fichier des constantes immédiates du callback) :

```bash
# les 5 MOV imm32 + 1 MOV imm16 dans TlsCallback_0 @ file ~0x9c0
```

### 3.3 XOR et tableau attendu

`expected[0..21]` = 22 octets @ RVA `0x22638` (symbole IDA `byte_140022638`), lecture directe dans le binaire :

```python
EXPECTED = bytes([106, 79, 11, 13, 30, 27, 47, 46, 35, 36, 36, 103,
                  45, 108, 0, 83, 23, 27, 52, 13, 69, 26])
```

Pour chaque `i` :

```text
inner[index[i]] = EXPECTED[i] ^ (3*i + 53)
```

(en traitant les octets en `unsigned char`).

### 3.4 Assemblage du flag

Construction dans l’ordre `i = 0..21` :

| i | index[i] | clé `3*i+53` | plaintext |
|---|---|---|---|
| 0 | 3 | 53 | `3` |
| 1 | 10 | 56 | `d` |
| … | … | … | … |

Résultat :

```text
CMO{th3_cr0wd_w4s_1n_0n_1t}
```

Le sens colle au scénario (« the crowd was in on it »).

---

## 4. Prédicat consolidé

```text
len(input) == 27
input[0:4]  == "CMO{"
input[26]   == '}'
∀ i ∈ [0,21]:
  input[index[i] + 4] XOR (3*i + 53) == expected[i]
```

avec `index[]` issu du TLS callback et `expected[]` en `.rdata`.

---

## 5. Vérification

**OK** (Wine + xvfb) :

```bash
python3 tools/nomorejokes-solve.py --check
# OK | ['Exactly. Even the heckler knew it.']
```

**KO** (mauvaise longueur ou mauvais contenu) :

```bash
printf 'CMO{aaaaaaaaaaaaaaaaaaaaaa}\n' | xvfb-run -a wine original/NMJ.exe
# Tough crowd.
```

---

## 6. Notes

- Ce n’est **pas** un keygen name→serial : une seule ligne fixe acceptée.
- Pas de section GDB/x64dbg ici : le prédicat tient en statique + lecture TLS.
- Les bases IDA locales (`*.id0` / `*.i64`) restent hors git ; l’ancrage ci-dessus utilise les VMA `0x14000…` du PE tel qu’analysé par IDA headless (MCP `ida`).