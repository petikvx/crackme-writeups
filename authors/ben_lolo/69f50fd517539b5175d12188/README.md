# Ben_Lolo's DebugMe

| | |
|---|---|
| **ID** | [`69f50fd517539b5175d12188`](https://crackmes.one/crackme/69f50fd517539b5175d12188) ([`ORIGIN.yml`](ORIGIN.yml)) |
| **Auteur** | Ben_Lolo (`ben_lolo`) |
| **Plateforme** | Linux ELF64 PIE, stripped, GCC 15.2 |
| **SHA-256** | `1ad23c5e6780abcf4cfe353d77e6af622b8b63b455ac670038e808d1177f4a77` |

## Fichiers

| Chemin | Rôle |
|---|---|
| `original/DebugMe` | binaire d'origine (non exécutable : `chmod +x` sur une copie) |
| `tools/debugme-solve.py` | solveur : tracer ptrace qui injecte `SIGFPE` et passe son PID en argument |

## Réponse

`./DebugMe <PID du debugger qui trace le process>` **et** un `SIGFPE` livré pendant le stage 1.

```bash
python3 -I tools/debugme-solve.py --check
# ... DebugMe stage 3: Pass / Well done :)
```

(pas de user/login ; le « serial » est le PID du tracer, donc dynamique.)

## Premier regard

- `file` : ELF64 PIE stripped ; `strings` : `/proc/self/status`, `TracerPid:`, `Pass`, `Fail`, `Well done :)`, `DebugMe stage 1/2/3`, `signal`, `atoi`.
- Aucune lecture stdin : la seule entrée est `argv[1]`.

## Flow

1. `main` (`0x10e0`) : `signal(SIGFPE, h)` avec `h = 0x1319`, affiche « stage 1 », `g = atoi(argv[1])` (`g` en `0x4074`, `-1` sans argument).
2. `f()` (`0x1259`) lit `/proc/self/status`, cherche la ligne `TracerPid:` et renvoie son `atoi` (1 si `fopen` échoue). `main` calcule `0x43 / f()` : **sans debugger `f()=0` → division par zéro → SIGFPE → handler `h`**. Avec un debugger, pas de fault : `puts("Fail")`.
3. Handler `h` : `signal(SIGFPE, SIG_DFL)`, `puts("Pass")`, « stage 2 », `a = f()`, `b = f()`, `a / b` (si `0` → `exit(0)` ; si les deux valent 0 → SIGFPE fatal). Puis `Pass`, « stage 3 », `if (g == a) "Well done :)" else "Fail"`.

## Comment on trouve

- Ancrage : `objdump -d -M intel original/DebugMe` (le binaire est petit, ~14 Ko ; pas besoin d'IDA).
- Le prédicat est `cmp [0x4074], ebx` en `0x1390` avec `ebx = f()` (`0x1351`) : l'entrée doit égaler le `TracerPid` lu dans le handler.
- Le handler n'est atteint normalement que sans debugger (division `0x43/0` en `0x1139`), alors que le stage 3 exige `TracerPid != 0` (sinon `0/0` → crash). Il faut donc **être tracé ET avoir un SIGFPE** : le tracer injecte `SIGFPE` à la reprise (`PTRACE_SYSCALL` avec `sig=8`).
- Piège : injecter trop tôt (au `write` du stage 1) laisse `g = 0` car `atoi(argv[1])` vient après l'`fflush` → « Fail ». Le solveur injecte au premier `openat` suivant le `write`, i.e. dans le `fopen("/proc/self/status")` de `main`, une fois `g` posé. Injecter à un `openat` plus tôt (ld.so charge libc) fait mourir le process.
- Piège : `TracerPid` est le PID du tracer (le solveur lui-même), donc `argv[1] = os.getpid()`.

## Vérification

```text
$ python3 -I tools/debugme-solve.py --check
DebugMe stage 1: Pass / stage 2: Pass / stage 3: Pass / Well done :)
OK
KO attendu (arg=1): True     # argv[1]=1 → "Fail"
```

Le binaire d'origine est copié dans un dossier temporaire (+x) pour l'exécution ; `original/` n'est jamais modifié. GDB n'a pas été utilisé (reverse statique + ptrace Python).

## Notes

- Le crackme est une « anti-debug inversée » : il faut un debugger pour réussir. Avec gdb : `run <pid-de-gdb>` ne suffit pas, il faut aussi `signal SIGFPE` pendant l'exécution (équivalent de l'injection du solveur).
