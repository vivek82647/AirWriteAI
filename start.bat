@echo off
title Air Write System - Launcher
color 0B
echo.
echo  ============================================
echo   Air Write System - Starting...
echo  ============================================
echo.

REM Try Chrome first
set CHROME="C:\Program Files\Google\Chrome\Application\chrome.exe"
set CHROME2="C:\Program Files (x86)\Google\Chrome\Application\chrome.exe"
set EDGE="C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
set EDGE2="C:\Program Files\Microsoft\Edge\Application\msedge.exe"

REM Get the directory of this batch file
set DIR=%~dp0
set FILE=%DIR%index.html

echo  Opening: %FILE%
echo.

IF EXIST %CHROME% (
    echo  [OK] Using Google Chrome
    start "" %CHROME% --allow-file-access-from-files --use-fake-ui-for-media-stream=false "%FILE%"
    goto done
)
IF EXIST %CHROME2% (
    echo  [OK] Using Google Chrome (x86)
    start "" %CHROME2% --allow-file-access-from-files --use-fake-ui-for-media-stream=false "%FILE%"
    goto done
)
IF EXIST %EDGE2% (
    echo  [OK] Using Microsoft Edge
    start "" %EDGE2% --allow-file-access-from-files "%FILE%"
    goto done
)
IF EXIST %EDGE% (
    echo  [OK] Using Microsoft Edge
    start "" %EDGE% --allow-file-access-from-files "%FILE%"
    goto done
)

echo  [!] Chrome/Edge not found at default path
echo  [i] Opening with default browser...
start "" "%FILE%"

:done
echo.
echo  App launched! Allow camera access when prompted.
echo  Press any key to close this window...
pause > nul
