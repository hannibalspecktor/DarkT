# DarkT

[Deutsch](README.md) | [English](README.en.md)

**Version:** `1.5` (maßgeblich ist `manifest.json`)

Firefox-Erweiterung mit dunklem Anthrazit, blauem aktivem Tab und wählbarer
Schriftfarbe: standardmäßig Weiß, außerdem Hellgelb, Hellgrün oder Cyan. Die
Auswahl erfolgt über das Toolbar-Symbol und bleibt lokal gespeichert. Das
Popup passt seine Sprache automatisch an Firefox an (Deutsch oder Englisch).

## Vorschau

| Weiß (Standard) | Hellgelb | Hellgrün | Cyan |
| --- | --- | --- | --- |
| ![DarkT-Vorschau Weiß](amo/screenshots/darkt-white.png) | ![DarkT-Vorschau Hellgelb](amo/screenshots/darkt-yellow.png) | ![DarkT-Vorschau Hellgrün](amo/screenshots/darkt-green.png) | ![DarkT-Vorschau Cyan](amo/screenshots/darkt-cyan.png) |

Die Screenshots sind Design-Vorschauen der Theme-Oberfläche. Eine einzelne
PNG-Vorschau der Standardfarbe liegt unter [`preview/preview.png`](preview/preview.png);
die interaktive HTML-Vorschau ist [`preview/preview.html`](preview/preview.html).

## Lizenz

Copyright (C) 2026 DarkT contributors.

DarkT steht unter der **GNU General Public License, Version 3, ausschließlich**
(`GPL-3.0-only`). Der vollständige Lizenztext befindet sich in `LICENSE`.

## Add-on bauen

### Voraussetzungen

- Windows, macOS oder Linux
- Python 3.8 oder neuer
- Keine zusätzlichen Pakete oder Bibliotheken

### Build

Im Projektverzeichnis ausführen:

```sh
python3 build.py
```

Unter Windows alternativ:

```powershell
py -3 build.py
```

Das Skript erstellt in `dist/`:

- `darkt-1.5.xpi` — das installierbare Firefox-Add-on
- `darkt-1.5-source.zip` — vollständiges Quelltext- und Buildpaket für AMO

`build.py` läuft nicht automatisch im Hintergrund. Nach Änderungen startest du
den Build manuell mit `python3 build.py` (unter Windows mit `py -3 build.py`).
Das Skript vergleicht für jedes Paket die enthaltenen Quelldateien mit dem
vorhandenen Archiv; unveränderte Pakete werden übersprungen. `README.md` ist
auch in der XPI enthalten und aktualisiert sie daher mit. Änderungen nur an
Dateien, die ausschließlich im Quelltextarchiv liegen, aktualisieren nur
dieses Archiv.

Die XPI enthält die Runtime-Dateien unverändert und mit Quellen, Lizenzen und
Übersetzungen. Der Build minifiziert oder generiert keinen JavaScript-Code.
Die AMO-Beschreibungen, Datenschutzhinweise und Vorschaubilder liegen unter
`amo/`.

## Add-on-Dateien

- `manifest.json`: Metadaten, Desktop-Firefox-Mindestversion und
  Datenschutzeinstufung
- `background.js` und `theme-data.js`: Theme-Farben anwenden und speichern
- `popup/`: Toolbar-Auswahl für die Schriftfarbe
- `_locales/en` und `_locales/de`: englische und deutsche Oberfläche
- `icons/`: Erweiterungssymbole
- `chrome/`: optionale `userChrome.css`-/`userContent.css`-Anpassungen
- `preview/preview.html` und `preview/preview.png`: interaktive und statische Design-Vorschau
- `amo/`: AMO-Listingtexte, Metadaten, Checkliste und Screenshots
- `LICENSE`: vollständiger GPL-3.0-only-Lizenztext
- `build.py`: erstellt XPI und Quelltextarchiv mit der Python-Standardbibliothek

## Berechtigungen und Datenschutz

DarkT benötigt nur die Firefox-Berechtigungen `theme` und `storage`.
`storage` hält die ausgewählte Palette ausschließlich lokal im Browser.
DarkT liest keine Webseiteninhalte, überträgt keine Daten und fordert keine
Host-Berechtigungen an. Das Manifest deklariert `none` für die Firefox-
Datenerfassung.

## Native Menü-Dropdowns

Firefox unter Linux kann native Menü-Dropdowns mit Systemfarben darstellen.
Für die Theme-Schriftfarbe in diesen Menüs ist `chrome/userChrome.css`
erforderlich. Die Installation ist in der Datei beschrieben. In Firefox 157+
können nicht ausgewählte Adressleisten-Vorschläge weiterhin Browser-
Standardfarben verwenden.

## Versionsschema

DarkT verwendet ausschließlich `Hauptversion.Nebenversion`. Auf `1.9` folgt
`2.0`. Die aktuelle Nummer steht in `manifest.json` und im Add-on-Popup.

## AMO-Veröffentlichung

Die deutschen und englischen Listingtexte stehen in
`amo/description.de.md` und `amo/description.en.md`. Vor jeder Veröffentlichung
die XPI und das dazugehörige Quelltextarchiv aus `dist/` verwenden und die
Checkliste `amo/RELEASE-CHECKLIST.md` abarbeiten. Das Quelltextarchiv muss
zusätzlich öffentlich neben der XPI bereitgestellt und verlinkt werden; der
AMO-Reviewer-Upload allein ist kein öffentlicher Quelltext-Download. Die
Listing-Vorschläge sind vorbereitet; AMO-Einreichung und Signierung erfolgen
im Developer Hub.
