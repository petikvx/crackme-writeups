#!/usr/bin/env python3
# Last of 25 (Ploxied) — mot de passe indépendant du nom d'utilisateur
T = "nottherealpass"
h = len(T) // 2
t = T[h:] + T[:h]            # annule le swap des moitiés
print("".join(chr((ord(c) + 1) ^ 0x20) for c in t))   # inverse de (c ^ 0x20) - 1
