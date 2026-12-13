# Dernière erreur Application pour arshi.exe (offset fautif utile pour le reverse)
$e = Get-WinEvent -FilterHashtable @{
  LogName = 'Application'; Id = 1000
} -MaxEvents 30 -ErrorAction SilentlyContinue |
  Where-Object { $_.Message -match 'arshi\.exe' } |
  Select-Object -First 1
if ($e) { $e.Message } else { 'No recent Application Error (1000) for arshi.exe in last 30 events.' }