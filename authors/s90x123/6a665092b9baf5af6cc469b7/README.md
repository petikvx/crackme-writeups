# S90x123's hard crack me

| | |
|---|---|
| **ID** | [`6a665092b9baf5af6cc469b7`](https://crackmes.one/crackme/6a665092b9baf5af6cc469b7) · [`ORIGIN.yml`](ORIGIN.yml) |
| **Auteur** | S90x123 |
| **Plateforme** | Windows PE32+ x86-64, console, MinGW (C++/libstdc++), 962 048 octets |
| **SHA-256** | `a599e0b7523298d91e79d37b2cf6cef6e5869db31e02c6b0081311ca10a14ef7` |

## Fichiers

| Fichier | Rôle |
|---|---|
| `original/crackme.exe` | binaire d'origine (non modifié) |
| `tools/s90x123-solve.py` | solveur (inversion de l'équation finale + brute-force) et `--check` |
| `tools/bf2.c` | brute-force C de la 2e moitié (appelé par le solveur via `gcc`) |

## Réponse

Le prédicat est une équation 32 bits sur un mot de passe de 20 caractères : il y a **beaucoup** de solutions valides. Exemple produit par le solveur :

```
petikpetikaaahflnutj
```

```bash
python3 -I tools/s90x123-solve.py          # mot de passe : petikpetikaaahflnutj
python3 -I tools/s90x123-solve.py -q       # mot de passe seul
python3 -I tools/s90x123-solve.py --first monpremier   # autre 1re moitié (10 car.)
python3 tools/s90x123-solve.py --check petikpetikaaahflnutj   # rejoue le code du PE (unicorn)
```

(Pas de champ user : `petik` sert ici simplement de 1re moitié, `petikpetik`.)

## Premier regard

- `file` : PE32+ console x86-64, stripé, MinGW ; `strings` : beaucoup de bruit libstdc++.
- Strings utiles : `SeDebugPrivilege`, `NtCreateThreadEx`, `NtSetInformationThread`, `NtQuerySystemInformation`, `NtQueryInformationProcess`, `Press Enter to exit...` → de l'anti-debug / thread caché, mais **qui ne touche pas au prédicat**.
- Les messages ne sont pas en clair : dans `.rdata` (`0x1400bd0d8`…) on trouve `(54=z*;))-5(>t`. XOR `0x5a` :

| VA | Clair |
|---|---|
| `0x1400bd0d8` | `Wrong password.` |
| `0x1400bd0e8` | `Access Granted.` |
| `0x1400bd100` | `Enter password: ` |

(`strings` ne les montre pas tels quels ; on les trouve en bruteforçant un XOR mono-octet sur le blob qui suit `Press Enter to exit...`.)

## Flow

1. Anti-debug : `IsDebuggerPresent`-like (IAT `0x1400ec6c4`), `CheckRemoteDebuggerPresent(GetCurrentProcess(), &x)` (`0x1400ec5c4`) et `PEB->BeingDebugged` (`gs:[0x60]+2`) → un flag `dbg` (`[rsp+0x2f]`). Si `dbg != 0`, on tombe sur « Wrong password. » même avec le bon mot de passe.
2. Affiche `Enter password: `, lit une ligne (`getline`).
3. Longueur == 20 (`cmp [rsp+0x38], 0x14`, `0x1400b8fc5`).
4. Deux hash chaînés + une équation finale (ci-dessous).

## Comment on trouve

**Ancrage** : `objdump -d -M intel --no-show-raw-insn original/crackme.exe`, puis recherche des `lea rdx,[rip+…] # 0x1400bd0d8 / 0x1400bd0e8` : la fonction de check est à `0x1400b8f03–0x1400b9057` (fin de `main`).

**Hash** (fonction `0x140001540`, `rcx=&std::string`, `rdx=début`, `r8=fin`, `r9d=seed`) :

```asm
shl ecx,6 ; shr edx,2
lea r9d,[rcx+rdx-0x61c88647]   ; (h<<6)+(h>>2)-0x61c88647
add r9d,c ; xor r9d,h          ; ^ h, + octet s[i]
... idiv 13 ; lea ecx,[rdx+1]  ; rotation = (i % 13) + 1
rol eax,cl
imul eax,eax,0x85ebca6b
mov r9d,eax ; shr r9d,0xf ; xor eax,r9d   ; h = t ^ (t>>15)
```

soit, pour `i` dans `[début, fin)` :
`t = (((h<<6)+(h>>2)-0x61c88647+s[i]) ^ h)`, `t = rol32(t,(i%13)+1)*0x85ebca6b`, `h = t ^ (t>>15)`. L'indice `i` est **absolu** (10..19 pour la 2e moitié).

**Prédicat** (`0x1400b8fcd–0x1400b9018`) :

```
h1 = H(s, 0, 10, 0x1505)
h2 = H(s, 10, 20, h1 ^ 0xc001d00d)
((h1 >> 3) ^ (h2 << 5)) + (h2 ^ 0xbb8daa74) == 0x60faf8e6   (mod 2^32)
```

**Résolution** :

1. Choisir librement la 1re moitié (`petikpetik`) → `h1 = 0xeb88baf3`.
2. Inverser l'équation pour `h2` : `h2<<5` et l'addition ne propagent qu'**vers le haut**, donc on construit `h2` bit par bit en vérifiant les bits bas → ici une seule solution, `h2 = 0x64e70a7c`.
3. Trouver 10 caractères dont `H(s,10,20,h1^0xc001d00d) == h2` : le hash n'est pas inversible simplement, brute-force C (`bf2.c`, a-z, 3 premiers `aaa`, 26⁷ ≈ 8·10⁹ essais, OpenMP) → `aaahflnutj` en ~0,3 s (chanceux : ~1 solution attendue sur 26⁷ essais pour une cible 32 bits).
4. Mot de passe : `petikpetik` + `aaahflnutj`.

**Pièges** : indices de rotation absolus (pas relatifs à la moitié) ; seed de la 2e moitié = `h1 ^ 0xc001d00d` ; tout le bruit anti-debug (`NtCreateThreadEx`…) est un leurre pour le prédicat ; message XOR `0x5a`.

## Vérification

**Limite honnête** : cette machine n'a ni Wine ni IDA, donc pas de run live du `.exe`. La preuve est faite en **émulant le code original du PE** (sections chargées depuis `original/crackme.exe`, exécution unicorn de `0x1400b8fcd` — appels réels à `0x140001540` compris — jusqu'à `0x1400b9021` = « Access Granted. » ou `0x1400b9040` = « Wrong password. ») :

```text
$ python3 tools/s90x123-solve.py --check petikpetikaaahflnutj
python : True
PE/unicorn : True        # atteint 0x1400b9021
$ python3 tools/s90x123-solve.py --check petikpetikaaahflnutk   # KO, dernier caractère changé
python : False
PE/unicorn : False       # atteint 0x1400b9040
```

Reste à confirmer sous Wine / Windows : le test `dbg` (debugger) n'est pas émulé — il faut lancer **sans debugger attaché**, sinon « Wrong password. ».

Pas de GDB ni de debug live utilisés.

## Notes

- Mot de passe non unique : toute 1re moitié donne une cible `h2` différente, et chaque cible est atteinte par ~1 chaîne de 10 caractères sur 2³² ; `--first` en produit d'autres.
- Le `--check` unicorn saute le test de longueur (démarre en `0x1400b8fcd`) ; la longueur 20 est vérifiée côté Python.
