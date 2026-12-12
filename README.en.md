# DarkT

[Deutsch](README.md) | [English](README.en.md)

**Version:** `1.5` (canonical value: `manifest.json`)

Firefox extension with a dark anthracite interface, a blue active tab, and
selectable text colors: white by default, plus yellow, light green, or cyan.
Choose a palette from the toolbar button; the selection is stored locally. The
popup follows Firefox's UI language (English or German).

## Preview

| White (default) | Yellow | Light green | Cyan |
| --- | --- | --- | --- |
| ![DarkT white preview](amo/screenshots/darkt-white.png) | ![DarkT yellow preview](amo/screenshots/darkt-yellow.png) | ![DarkT green preview](amo/screenshots/darkt-green.png) | ![DarkT cyan preview](amo/screenshots/darkt-cyan.png) |

These are design previews of the theme interface. A single PNG preview of the
default color is available at [`preview/preview.png`](preview/preview.png);
the interactive version is [`preview/preview.html`](preview/preview.html).

## License

Copyright (C) 2026 DarkT contributors.

DarkT is distributed under the **GNU General Public License, version 3 only**
(`GPL-3.0-only`). The full license text is in `LICENSE`.

## Build

### Requirements

- Windows, macOS, or Linux
- Python 3.8 or later
- No additional packages or libraries

### Build command

Run this in the project directory:

```sh
python3 build.py
```

On Windows, use:

```powershell
py -3 build.py
```

The script creates these files in `dist/`:

- `darkt-1.5.xpi` — the installable Firefox add-on
- `darkt-1.5-source.zip` — the complete source and build package for AMO

The build does not run automatically in the background. After making changes,
start it manually with `python3 build.py` (on Windows, `py -3 build.py`). It
compares each package's included files with its current archive and skips
unchanged packages. `README.md` is also in the XPI, so editing it rebuilds the
XPI too. Changes to files included only in the source archive rebuild only
that archive.

The XPI contains the runtime files unchanged, with source, license, and locale
files included. The build does not minify or generate JavaScript code. AMO
listing text, privacy statements, and preview images are in `amo/`.

## Project files

- `manifest.json`: metadata, minimum desktop Firefox version, and data
  collection declaration
- `background.js` and `theme-data.js`: apply and store theme colors
- `popup/`: toolbar palette selector
- `_locales/en` and `_locales/de`: English and German interface translations
- `icons/`: extension icons
- `chrome/`: optional `userChrome.css` and `userContent.css` customization
- `preview/preview.html` and `preview/preview.png`: interactive and static design previews
- `amo/`: listing copy, metadata, checklist, and screenshots
- `LICENSE`: full GPL-3.0-only text
- `build.py`: creates the XPI and source archive using Python's standard library

## Permissions and privacy

DarkT requests only Firefox's `theme` and `storage` permissions. `storage`
keeps the selected palette locally in the browser. DarkT does not read website
content, transmit data, or request host permissions. The manifest declares
`none` for Firefox data collection.

## Native menu dropdowns

Firefox on Linux may render native menu dropdowns using system colors.
`chrome/userChrome.css` is required for the selected theme text color in those
menus; installation instructions are in that file. In Firefox 157 and later,
unselected address-bar suggestions may continue to use browser-default colors.

## Versioning

DarkT uses only `major.minor` versions. After `1.9`, the next version is `2.0`.
The current version is in `manifest.json` and the add-on popup.

## AMO publication

German and English listing copy is in `amo/description.de.md` and
`amo/description.en.md`. Before each release, use the matching XPI and source
archive from `dist/` and follow `amo/RELEASE-CHECKLIST.md`. The listing
materials are prepared. Publish the source archive publicly alongside the XPI
and link it from the add-on/project page; the AMO reviewer upload alone is not
a public source download. Submission and signing are done in the AMO Developer
Hub.
