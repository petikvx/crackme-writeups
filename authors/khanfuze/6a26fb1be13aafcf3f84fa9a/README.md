# khanfuze's CM1_AntiDisassemblyDemo

| | |
|---|---|
| **ID** | [`6a26fb1be13aafcf3f84fa9a`](https://crackmes.one/crackme/6a26fb1be13aafcf3f84fa9a) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | khanfuze |
| **Plateforme** | Windows PE32 (i386), console, MSVC |
| **SHA-256** | `333d6ae261b2f96ffd48036a4e828091a32d4e1c6b5f43ceee0e693707a5ed5d` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/CM1_AntiDisassembly.exe` | binaire d'origine (non modifié) |
| `tools/khanfuze-solve.py` | solveur (extrait le mot de passe du binaire) + `--check` (émulation) |

## Réponse

Pas de user : un mot de passe fixe de 35 caractères.

```
Ant1D3buggerAndAnt1D1sass3mblerD3mo
```

```bash
python3 -I tools/khanfuze-solve.py          # affiche le mot de passe
python3 -I tools/khanfuze-solve.py -q       # mot de passe seul
python3 tools/khanfuze-solve.py --check     # émule le check : correct / wrong (nécessite `pip install unicorn`)
```

## Premier regard

- `file` : PE32 console i386, 5 sections, CRT MSVC statique ; aucun string parlant (`strings` ne montre rien) : tous les messages sont construits **octet par octet sur la pile** (`mov DWORD PTR [ebp-x], 0x41`…).
- Entrée `0x401df0` → `main` `0x4015a0` (appelé depuis `0x401d3c`).
- Le leurre : `main` affiche `The FLAG is : LOL_This_is_not_the_FLAG`. Ce n'est pas le mot de passe.

## Flow

1. `main` (`0x4015a0`) construit et affiche le prompt (`Enter ...`, certains caractères calculés via `pow()`), puis `scanf("%63s")` (format `0x417170`) dans le buffer global `0x422948`.
2. Elle installe un handler SEH (`push 0x401590 ; mov fs:[0], esp`) puis exécute une **division par zéro** volontaire :
   ```
   401774  movsx ecx,[buf+0]
   40177b  imul  eax,ecx,0x63 ; shl eax,0xc
   ...     ecx = buf[1] * (buf[1] - buf[1])   ; = 0
   4017b5  div   ecx                          ; #DE
   ```
   Le code qui suit (faux leurre `The FLAG…`, copie de 16 octets dans le buffer…) n'est **jamais exécuté** — il ne sert qu'à tromper le désassemblage statique.
3. Le handler `0x401590` : `xor eax,eax ; je +1` saute l'octet `e8`, et l'octet suivant redécode comme `jmp 0x401580` ; à `0x401580` le même truc (`xor eax,eax; je +1`) fait réinterpréter `68 00 10 40 00 c3` = `push 0x401000 ; ret`. Le contrôle passe donc à la **vraie fonction de check `0x401000`**.
4. `0x401000` compare `buf[0..34]` à un tableau de 35 dwords construit sur la pile, puis exige `buf[35]` ∈ {`\0`, `\n`, `\r`}. Écrit `correct` ou `wrong` via `_write(1, …)` (`0x40a5d9`).

## Comment on trouve

**Ancrage** : `objdump -d -M intel original/CM1_AntiDisassembly.exe` (pas d'IDA/gdb/wine sur cette machine). Les xrefs sur le buffer `0x422948` montrent deux consommateurs : `main` (qui y écrit via `scanf`) et `0x401000` (qui le lit à `0x401346` : `cmp edx, [ebp+eax*4-0x100]`, boucle `i < 0x23`).

**Tableau attendu** : la fonction `0x401000` stocke des dwords en `[ebp-0x100 + 4*i]`. Deux types d'entrées :

- immediates directs : `mov DWORD PTR [ebp-0x100], 0x41` → `A`, `0x6e` → `n`, `0x74` → `t`, `0x31` → `1`, `0x44` → `D`, `0x33` → `3`, `0x62` → `b`, `0x75` → `u` …
- valeurs **calculées** par `pow()` (`call 0x409df0`, doubles lus dans `.rdata` : `0x417180=2.0`, `0x417188=3.0`, `0x417190=5.0`, `0x4171a0=10.0`) puis `cvttsd2si`, `imul ×3`, `add k`. Piège : les arguments sont poussés en ordre inverse, `pow(x,y)` avec `x` = dernier poussé. Exemple (slot 8, `-0xe0`) : `pow(2,5)=32` ; `32*3+7 = 103 = 'g'`. Autre : `pow(3,2)+0x58 = 0x61 = 'a'`… même mécanique avec d'autres constantes ; le solveur rejoue toutes ces formules depuis le désassemblage.

**Assemblage** : slots triés de `-0x100` (index 0) à `-0x78` (index 34) :

```
A n t 1 D 3 b u g g e r A n d A n t 1 D 1 s a s s 3 m b l e r D 3 m o
```
= `Ant1D3buggerAndAnt1D1sass3mblerD3mo` (« Anti-debugger and anti-disassembler Demo » en leet).

**Pièges** : (1) l'ordre des arguments de `pow` ; (2) les slots ne sont pas contigus dans le source (index 0x100 → 0x78, un dword par caractère, pas un tableau de chars) ; (3) tout le code « évident » après la division est mort ; le check est au début du fichier, avant `main`.

## Vérification

Ni Wine ni GDB disponibles ici : preuve par **émulation (unicorn) de la vraie fonction `0x401000`** extraite du PE (sections mappées telles quelles ; seuls `pow` `0x409df0`, `_write` `0x40a5d9` et le cookie `0x401a80` sont hookés). Ce n'est donc **pas** une exécution complète du `.exe` (le chemin div/0 → SEH n'est pas rejoué ; lu statiquement).

```
$ python3 tools/khanfuze-solve.py --check
password = Ant1D3buggerAndAnt1D1sass3mblerD3mo
'Ant1D3buggerAndAnt1D1sass3mblerD3mo'         -> 'correct'
'petik'                                       -> 'wrong'
'Ant1D3buggerAndAnt1D1sass3mblerD3mX'         -> 'wrong'
```

## Notes

- Le binaire ne prend pas de nom d'utilisateur ; `petik` n'a donc pas lieu d'être (il est utilisé uniquement comme entrée KO).
- La preuve en Wine reste à faire sur une machine qui l'a : `echo Ant1D3buggerAndAnt1D1sass3mblerD3mo | xvfb-run -a wine original/CM1_AntiDisassembly.exe`.
