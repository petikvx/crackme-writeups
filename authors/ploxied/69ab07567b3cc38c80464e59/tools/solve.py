#!/usr/bin/env python3
# Vérifie le mot de passe de Ploxied's Silent Lock sous wine.
import os, subprocess
PW = 'PWD!!^-12345-!XD'
exe = os.path.join(os.path.dirname(__file__), '..', 'original', 'crackme.exe')
out = subprocess.run(['wine', exe], input=PW + '\n', capture_output=True, text=True, timeout=60).stdout
print(PW)
print('OK' if 'Congrats' in out else 'FAIL', out.strip().splitlines()[-1] if out.strip() else '')
