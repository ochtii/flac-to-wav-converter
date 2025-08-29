FLAC zu WAV Audio-Konverter v1.7
===================================

BESCHREIBUNG:
Dieses Tool konvertiert automatisch alle FLAC-Dateien in WAV-Format
und bereinigt problematische Dateinamen (z.B. Ausrufezeichen).

VERWENDUNG:
1. FLAC-Dateien in den "input"-Ordner legen
2. start.bat doppelklicken
3. Konvertierte WAV-Dateien im "output"-Ordner finden

FEATURES:
---------
✓ Automatische FFmpeg-Erkennung (lokal oder System)
✓ Automatische Dateinamen-Bereinigung (entfernt Ausrufezeichen)
✓ Batch-Konvertierung aller FLAC-Dateien
✓ Erhaltung der Original-Metadaten
✓ Detaillierte Fortschrittsanzeige
✓ Umfassende Fehlerbehandlung


DATEIEN:
--------
- start.bat: Haupt-Konvertierungsskript
- clean_names.ps1: PowerShell-Skript für Dateinamen-Bereinigung
- input/: Ordner für FLAC-Eingabedateien
- output/: Ordner für WAV-Ausgabedateien
- ffmpeg/: Lokaler FFmpeg-Ordner (optional)

CHANGELOG:
----------
v1.7: PowerShell-basierte Dateinamen-Bereinigung für zuverlässige Ausrufezeichen-Entfernung
v1.6: Automatische Ausrufezeichen-Entfernung aus Dateinamen
v1.5: Verbesserte FFmpeg-Pfad-Erkennung mit lokalem und System-Fallback
v1.4: Detaillierte Fehlerbehandlung und Installationsanweisungen
v1.3: Automatische Ordnererstellung und Dateizählung
v1.2: FFmpeg-Pfad-Erkennung hinzugefügt
v1.1: Batch-Verarbeitung aller FLAC-Dateien
v1.0: Grundlegende FLAC zu WAV Konvertierung

PROBLEMLÖSUNG:
--------------
"FFmpeg nicht gefunden":
- FFmpeg herunterladen und korrekt installieren
- Pfade in start.bat überprüfen

"Datei nicht gefunden":
- Sicherstellen, dass FLAC-Dateien im input-Ordner sind
- Überprüfen, ob Dateinamen Sonderzeichen enthalten

"Keine FLAC-Dateien gefunden":
- input-Ordner überprüfen
- Dateierweiterung .flac bestätigen

  bin/          - FFmpeg Binärdateien (ffmpeg.exe, ffplay.exe, ffprobe.exe)
start.bat       - Das Hauptskript zum Starten der Konvertierung
README.txt      - Diese Datei

VORAUSSETZUNGEN:
- FFmpeg wird automatisch erkannt:
  1. Zuerst im Projektordner: ffmpeg\bin\ffmpeg.exe (empfohlen)
  2. Fallback: C:\ffmpeg\bin\ffmpeg.exe (System-Installation)
  3. Falls nicht gefunden: Klare Fehlermeldung mit Download-Link
- Windows mit PowerShell

INSTALLATION VON FFMPEG:
Option 1 (Lokal - empfohlen für Portabilität):
1. Lade FFmpeg von https://ffmpeg.org/download.html herunter
2. Entpacke es in den Projektordner als "ffmpeg"
3. Die Struktur sollte sein: ffmpeg\bin\ffmpeg.exe

Option 2 (System-weit):
1. Lade FFmpeg von https://ffmpeg.org/download.html herunter
2. Entpacke es nach C:\ffmpeg\
3. Die Struktur sollte sein: C:\ffmpeg\bin\ffmpeg.exe

Das Skript erkennt FFmpeg dann automatisch in dieser Reihenfolge.

BEKANNTE PROBLEME:
- Dateien mit Ausrufezeichen (!) im Namen können Batch-Processing-Probleme verursachen
- Das Skript erkennt automatisch solche Dateien und benennt sie um (entfernt Ausrufezeichen)
- Nach der Umbenennung werden alle Dateien normal konvertiert

AUTOMATISCHE BEHANDLUNG:
Das Skript behandelt problematische Dateinamen vollautomatisch:
1. Erkennung von Dateien mit Ausrufezeichen vor der Konvertierung
2. Automatische Umbenennung (Ausrufezeichen werden entfernt)
3. Normale Konvertierung aller Dateien ohne Probleme

BEISPIEL-BEFEHL für manuelle Konvertierung:
ffmpeg.exe -y -i "input\dateiname.flac" "output\dateiname.wav"
(Verwende den Pfad zu deiner FFmpeg-Installation)

UNTERSTÜTZTE FORMATE:
Eingabe: FLAC
Ausgabe: WAV (16-bit, 44.1kHz, Stereo)

Erstellt: August 2025 by OIDA Labs
