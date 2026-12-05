# iojaiustin's Phantom

| | |
|---|---|
| **ID** | [`6b11c7cfc0ad374eab081dd2`](https://crackmes.one/crackme/6b11c7cfc0ad374eab081dd2) |
| **Auteur** | iojaiustin |
| **Plateforme** | Linux ELF64 (PIE, x86-64) |
| **Langage** | C (GCC 14.2.0, Debian) |
| **Difficulté** | 4.0 |
| **SHA-256** | `981183054eb80304d708dbce09be62b8f74b8e6d9ea75adc53258b28111b9590` |

## TL;DR

Ce n'est pas un keygen mais un **challenge d'exploitation (pwn)**. Le binaire « PHANTOM v3.1.0 »
expose une console à 3 options. Deux bugs :

1. **Option 2 (`scan_frequency`)** : `printf(buffer)` sur l'entrée utilisateur -> **format string** (fuite mémoire).
2. **Option 1 (`submit_report`)** : `read(0, buf, 0x100)` dans un buffer de `0x50` octets -> **stack buffer overflow**.

Protections : NX, PIE, stack canary. Pas de fonction « win » ni de `system` importé.

**Solution** : fuiter *canary + base PIE + base libc* via le format string, puis exploiter le débordement
pour poser une chaîne **ROP ret2libc** -> `system("/bin/sh")`. Shell obtenu de façon fiable (3/3).
Solveur : [`tools/solve.py`](tools/solve.py).

## Analyse

Binaire **non strippé**. Fonctions : `banner`, `console`, `submit_report`, `scan_frequency`, `gadgets`, `setup`, `main`.

Un gadget ROP est offert « gratuitement » :

```
gadgets:
  5f    pop rdi
  c3    ret
```

### Bug 1 — format string (`scan_frequency`, menu 2)

```c
char buf[0x28];
fgets(buf, 0x20, stdin);
printf("[scan] Scanning: ");
printf(buf);            // format string : buf est le format !
```

Le buffer utilisateur commence au **6e** argument de `printf`. En scannant la pile :

| Spéc. | Contenu | Usage |
|---|---|---|
| `%11$p` | **stack canary** (finit par `00`) | rejouer le canary |
| `%13$p` | retour dans `console` (= PIE + `0x1442`) | base PIE |
| `%21$p` | pointeur libc (`__libc_start_call_main` + `0x29ca8`) | base libc |

### Bug 2 — overflow (`submit_report`, menu 1)

```c
char buf[0x50];
printf("[intel] Submit threat report: ");
read(0, buf, 0x100);    // 0x100 > 0x50 -> débordement
```

Pile : `buf` à `rbp-0x50`, canary à `rbp-0x8`. Décalage `buf` -> canary = `0x48`.

## Exploitation (ret2libc)

1. Menu 2 : envoyer `%11$p.%13$p.%21$p` -> canary, base PIE, base libc.
2. Menu 1 : charge utile :

```
'A'*0x48 + canary + fake_rbp(8) + [ret] + [pop_rdi] + binsh + system
```

   Le `ret` seul réaligne la pile sur 16 (pour le `movaps` de `system`), `pop rdi` charge `"/bin/sh"`,
   puis saut dans `system`.
3. Menu 3 pour sortir de la boucle console -> le retour déclenche la ROP -> **shell**.

Les offsets libc sont résolus dynamiquement depuis la libc du système (`readelf --dyn-syms` +
recherche de `"/bin/sh"`), donc le solveur s'adapte à la libc courante.

## Reproduire

```bash
cd tools
python3 solve.py ../original/phantom
# [*] canary / pie base / libc base
# [+] shell confirmed, whoami= box
# SOLVED
```

## Status

- [x] reverse
- [x] write-up
- [x] solveur (`tools/solve.py`, ret2libc, 3/3)
