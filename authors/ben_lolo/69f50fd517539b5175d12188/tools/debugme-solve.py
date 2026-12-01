#!/usr/bin/env python3
"""Ben_Lolo DebugMe : la réponse = PID du tracer (argv[1]).

Le solveur est lui-même le tracer : il lance DebugMe sous ptrace avec
argv[1] = son propre PID, injecte un SIGFPE (stage 1 -> handler) et vérifie.
Usage : debugme-solve.py [-q] [--check] [chemin/DebugMe]
"""
import argparse, ctypes, os, shutil, signal, sys, tempfile

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
TRACEME, PEEKUSER, SYSCALL = 0, 3, 24
ORIG_RAX = 15 * 8


def run(binary, arg=None):
    pid_arg = str(os.getpid()) if arg is None else str(arg)
    tmp = tempfile.mkdtemp(prefix="debugme-")
    exe = os.path.join(tmp, "DebugMe")
    shutil.copy(binary, exe)
    os.chmod(exe, 0o755)
    r, w = os.pipe()
    pid = os.fork()
    if pid == 0:
        os.dup2(w, 1)
        libc.ptrace(TRACEME, 0, None, None)
        os.execv(exe, [exe, pid_arg])
    os.close(w)
    injected = seen_write = False
    _, st = os.waitpid(pid, 0)  # SIGTRAP après exec
    while True:
        sig = 0
        if os.WIFSTOPPED(st):
            if os.WSTOPSIG(st) == signal.SIGTRAP:  # stop syscall (sans TRACESYSGOOD)
                nr = libc.ptrace(PEEKUSER, pid, ORIG_RAX, None)
                seen_write = seen_write or nr == 1  # prompt stage 1 déjà affiché
                if not injected and seen_write and nr in (2, 257):
                    sig, injected = signal.SIGFPE, True  # openat(/proc/self/status) de f(), après atoi(argv[1])
            else:
                sig = os.WSTOPSIG(st)
        libc.ptrace(SYSCALL, pid, None, sig)
        _, st = os.waitpid(pid, 0)
        if os.WIFEXITED(st) or os.WIFSIGNALED(st):
            break
    out = b""
    while (c := os.read(r, 4096)):
        out += c
    shutil.rmtree(tmp, ignore_errors=True)
    return out.decode(errors="replace"), st


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("binary", nargs="?", default=os.path.join(
        os.path.dirname(os.path.abspath(__file__)), "..", "original", "DebugMe"))
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--check", action="store_true", help="lance le binaire pour vérifier")
    a = ap.parse_args()
    if a.q and not a.check:
        print("argv[1] = PID du tracer (ex. $$ du solveur ; voir --check)")
        return
    out, st = run(a.binary)
    ok = "Well done" in out
    if not a.q:
        print(out)
    print("OK" if ok else "KO", file=sys.stderr)
    bad, _ = run(a.binary, 1)
    print("KO attendu (arg=1):", "Fail" in bad and "Well done" not in bad, file=sys.stderr)
    sys.exit(0 if ok else 1)

main()
