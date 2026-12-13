@echo off
setlocal EnableDelayedExpansion
set EXE=arshi.exe
if not exist "%EXE%" set EXE=%~dp0..\original\arshi.exe

echo === Prompt only (tapez une ligne apres Passphrase - ) ===
echo Lancez manuellement: %EXE%
echo.

for %%K in (
  "unencryptable love"
  "Unencryptable Love"
  "UNENCRYPTABLE LOVE"
  "ARSHI-V2-DEC-unencryptable-love!!!"
  "ARSHI-V2-MIRAGE-unencryptable-love--"
  "-MATRIX-TRAP-INSIIDE-ARSI-V2-MIRAND-I-TG0LLED-Y0U-WITH-A-FAKE-Z3AGE"
  "petik"
) do (
  echo.
  echo === --key %%K ===
  "%EXE%" --key %%K
  echo ERRORLEVEL=!ERRORLEVEL!
)
endlocal