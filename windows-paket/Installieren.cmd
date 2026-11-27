@echo off
setlocal
title Kassenzaehler installieren
rem Kopiert die App nach %LOCALAPPDATA%\Kassenzaehler und legt eine Desktop-Verknuepfung an.
rem Keine Admin-Rechte, keine Registry-Aenderungen.

set "QUELLE=%~dp0Kassenzaehler.html"
set "ZIEL=%LOCALAPPDATA%\Kassenzaehler"

if not exist "%QUELLE%" (
  echo Die Datei Kassenzaehler.html wurde nicht gefunden.
  echo Bitte den ganzen Ordner entpacken und Installieren.cmd darin starten.
  echo.
  pause
  exit /b 1
)

if not exist "%ZIEL%" mkdir "%ZIEL%"
copy /y "%QUELLE%" "%ZIEL%\Kassenzaehler.html" >nul
if errorlevel 1 (
  echo Die Datei konnte nicht nach "%ZIEL%" kopiert werden.
  echo.
  pause
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $f = Join-Path $env:ZIEL 'Kassenzaehler.html'; $edge = @(${env:ProgramFiles(x86)}, $env:ProgramFiles, $env:LOCALAPPDATA) | Where-Object { $_ } | ForEach-Object { Join-Path $_ 'Microsoft\Edge\Application\msedge.exe' } | Where-Object { Test-Path $_ } | Select-Object -First 1; $desk = [Environment]::GetFolderPath('Desktop'); $lnk = Join-Path $desk ('Kassenz' + [char]0xE4 + 'hler.lnk'); $s = (New-Object -ComObject WScript.Shell).CreateShortcut($lnk); if ($edge) { $s.TargetPath = $edge; $s.Arguments = '--app=' + ([Uri]$f).AbsoluteUri; $s.IconLocation = $edge + ',0'; Write-Host 'Verknuepfung oeffnet die App in Microsoft Edge (App-Modus).' } else { $s.TargetPath = $f; Write-Host 'Edge nicht gefunden: Verknuepfung oeffnet die HTML-Datei im Standardbrowser.' }; $s.WorkingDirectory = $env:ZIEL; $s.Description = 'Kassenbeutel zaehlen'; $s.Save(); Write-Host ('Verknuepfung angelegt: ' + $lnk) } catch { Write-Host ('Fehler: ' + $_.Exception.Message); exit 1 }"
if errorlevel 1 (
  echo.
  echo Die Verknuepfung konnte nicht angelegt werden.
  echo Die App liegt trotzdem hier: %ZIEL%\Kassenzaehler.html
  echo.
  pause
  exit /b 1
)

echo.
echo Fertig. Die App liegt in: %ZIEL%
echo Auf dem Desktop gibt es jetzt die Verknuepfung "Kassenzaehler".
echo.
pause
