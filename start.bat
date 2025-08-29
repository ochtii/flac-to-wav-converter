@echo off
cd /d "%~dp0"

REM FFmpeg-Pfade definieren
set LOCAL_FFMPEG=%~dp0ffmpeg\bin\ffmpeg.exe
set SYSTEM_FFMPEG=C:\ffmpeg\bin\ffmpeg.exe

REM FFmpeg-Pfad ermitteln
if exist "%LOCAL_FFMPEG%" (
    set FFMPEG_PATH=%LOCAL_FFMPEG%
    echo FFmpeg gefunden im lokalen Ordner: %LOCAL_FFMPEG%
) else if exist "%SYSTEM_FFMPEG%" (
    set FFMPEG_PATH=%SYSTEM_FFMPEG%
    echo FFmpeg gefunden im System-Ordner: %SYSTEM_FFMPEG%
) else (
    echo ============================================
    echo FEHLER: FFmpeg nicht gefunden!
    echo ============================================
    echo FFmpeg wird benoetigt, um FLAC-Dateien zu konvertieren.
    echo.
    echo Gesucht in folgenden Pfaden:
    echo 1. %LOCAL_FFMPEG%
    echo 2. %SYSTEM_FFMPEG%
    echo.
    echo LOESUNG:
    echo - Lade FFmpeg von https://ffmpeg.org/download.html
    echo - Entpacke es nach C:\ffmpeg\ oder in den Projektordner als ffmpeg\
    echo - Stelle sicher, dass ffmpeg.exe im bin\ Unterordner liegt
    echo ============================================
    pause
    exit /b 1
)

if not exist "input" mkdir input
if not exist "output" mkdir output

REM Entferne Ausrufezeichen aus Dateinamen
echo Pruefe und bereinige Dateinamen...
powershell -ExecutionPolicy Bypass -File clean_names.ps1

echo Dateinamen bereinigt. Starte Konvertierung...

setlocal enabledelayedexpansion
set count=0
for %%f in (input\*.flac) do set /a count+=1
if !count! EQU 0 (
    echo Fehler: Keine FLAC-Dateien im input-Ordner gefunden!
    pause
    exit /b
)

echo Konvertiere alle !count! FLAC-Dateien aus dem input-Ordner nacheinander...
for %%f in (input\*.flac) do (
    echo Verarbeite: %%~nxf
    "%FFMPEG_PATH%" -y -i "%%f" "output\%%~nf.wav"
)

echo.
echo FERTIG! Alle WAV-Dateien sind im output-Ordner.
pause
