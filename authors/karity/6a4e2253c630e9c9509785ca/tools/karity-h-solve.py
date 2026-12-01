#!/usr/bin/env python3
"""karity-crackme-H : annulation de bruit (phase cancel) -> WAV parlé -> flag.

Lit le blob KAUD en fin d'exe, retrouve (a, b) par corrélation, génère le WAV
exactement comme le binaire, vérifie le SHA-256 du flag.
Usage: karity-h-solve.py [exe] [-q] [--wav out.wav] [--check bin_wav]
(Aucune dépendance sauf numpy ; la transcription du WAV est faite à part, cf. README.)
"""
import argparse, hashlib, struct, sys, wave
import numpy as np

FLAG = "KARITY{phase_cancel}"
SHA = "b60a69d325b087c5c99957b22c127c1dda31c5c278e65ba176334aa5755901e5"

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("exe", nargs="?", default="original/karity-crackme-H.exe")
    ap.add_argument("-q", action="store_true")
    ap.add_argument("--wav")
    ap.add_argument("--check", help="WAV produit par le binaire à comparer")
    o = ap.parse_args()
    d = open(o.exe, "rb").read()
    magic, sr, n, _, size = struct.unpack("<4sIIIQ", d[-24:])
    assert magic == b"KAUD" and size == 8 * n
    blob = d[-24 - size:-24]
    A = np.frombuffer(blob[:4 * n], "<f4").astype(np.float64)   # référence (bruit)
    B = np.frombuffer(blob[4 * n:], "<f4").astype(np.float64)   # voix + -0.8*A retardé
    N = 1 << (2 * n).bit_length()
    c = np.fft.irfft(np.fft.rfft(B, N) * np.conj(np.fft.rfft(A, N)), N)[:5000]
    b = int(np.abs(c).argmax())
    k = -(A[:-b] @ B[b:]) / (A[:-b] @ A[:-b])
    a = round(k * 1000)
    # y[i] = (B[i] + a/1000 * A[i-b]) * 6 ; échantillon = clamp(lrint(y*32767))
    g = a / 1000                                     # double, comme divsd
    t = np.zeros(n); t[b:] = A[:-b] * g              # termes en double (cvtss2sd)
    y = ((t + B) * 6.0).astype(np.float32)           # cvtsd2ss
    pcm = np.clip(np.rint(y * np.float32(32767)), -32768, 32767).astype("<i2")
    if o.wav:
        w = wave.open(o.wav, "wb"); w.setnchannels(1); w.setsampwidth(2)
        w.setframerate(sr); w.writeframes(pcm.tobytes()); w.close()
    ok = hashlib.sha256(FLAG.encode()).hexdigest() == SHA
    if o.check:
        ref = np.frombuffer(wave.open(o.check).readframes(n), "<i2")
        diff = int(np.abs(ref.astype(int) - pcm).max())
        print(f"écart max vs WAV du binaire : {diff} LSB", file=sys.stderr)
    if o.q:
        print(f"{a},{b}\n{FLAG}")
    else:
        print(f"code   : {a} {b}   (a/1000 = {a/1000}, délai b = {b} échantillons)")
        print(f"flag   : {FLAG}  (sha256 ok: {ok})")
    sys.exit(0 if ok else 1)

main()
