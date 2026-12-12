#!/usr/bin/env python3
# Copyright (C) 2026 DarkT contributors
# SPDX-License-Identifier: GPL-3.0-only

import json
import re
import sys
from pathlib import Path
from typing import Tuple
from zipfile import BadZipFile, ZIP_DEFLATED, ZipFile, ZipInfo

ROOT = Path(__file__).resolve().parent
RUNTIME_FILES = (
    "manifest.json",
    "LICENSE",
    "README.md",
    "background.js",
    "theme-data.js",
    "popup/popup.html",
    "popup/popup.css",
    "popup/popup.js",
    "_locales/en/messages.json",
    "_locales/de/messages.json",
    "icons/icon-48.png",
    "icons/icon-96.png",
    "icons/icon-128.png",
)
SOURCE_FILES = (
    "README.md",
    "README.en.md",
    "LICENSE",
    "manifest.json",
    "build.py",
    "background.js",
    "theme-data.js",
    "popup/popup.html",
    "popup/popup.css",
    "popup/popup.js",
    "_locales/en/messages.json",
    "_locales/de/messages.json",
    "icons/icon-48.png",
    "icons/icon-96.png",
    "icons/icon-128.png",
    "chrome/userChrome.css",
    "chrome/userContent.css",
    "preview/preview.html",
    "preview/preview.png",
    "tools/make-icons.ps1",
    "amo/description.de.md",
    "amo/description.en.md",
    "amo/release-notes.de.md",
    "amo/release-notes.en.md",
    "amo/privacy.de.md",
    "amo/privacy.en.md",
    "amo/metadata.json",
    "amo/RELEASE-CHECKLIST.md",
    "amo/screenshots/darkt-yellow.png",
    "amo/screenshots/darkt-green.png",
    "amo/screenshots/darkt-cyan.png",
    "amo/screenshots/darkt-white.png",
)
ARCHIVE_TIME = (2020, 1, 1, 0, 0, 0)


def write_archive(output: Path, files: Tuple[str, ...]) -> None:
    output.parent.mkdir(parents=True, exist_ok=True)
    with ZipFile(output, "w", ZIP_DEFLATED, compresslevel=9) as archive:
        for name in sorted(files):
            path = ROOT / name
            if not path.is_file():
                raise FileNotFoundError(f"Required source file is missing: {name}")
            info = ZipInfo(name, ARCHIVE_TIME)
            info.compress_type = ZIP_DEFLATED
            info.external_attr = 0o100644 << 16
            archive.writestr(
                info,
                path.read_bytes(),
                compress_type=ZIP_DEFLATED,
                compresslevel=9,
            )

    with ZipFile(output) as archive:
        corrupt_file = archive.testzip()
        if corrupt_file:
            raise RuntimeError(f"Archive verification failed: {corrupt_file}")


def archive_is_current(output: Path, files: Tuple[str, ...]) -> bool:
    if not output.is_file():
            return False

    expected_names = sorted(files)
    try:
            with ZipFile(output) as archive:
                if archive.namelist() != expected_names or archive.testzip():
                    return False
                return all(
                    archive.read(name) == (ROOT / name).read_bytes()
                    for name in expected_names
                )
    except BadZipFile:
            return False


def build_if_changed(output: Path, files: Tuple[str, ...]) -> None:
    if archive_is_current(output, files):
            print(f"Unchanged: {output}")
            return

    write_archive(output, files)
    print(f"Created: {output}")


def main() -> None:
    manifest_path = ROOT / "manifest.json"
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    version = manifest.get("version", "")
    if not re.fullmatch(r"[0-9]+\.[0-9]+", version, flags=re.ASCII):
        raise ValueError(f"Version must use major.minor format, got: {version}")
    if manifest.get("manifest_version") != 2:
        raise ValueError("Unexpected WebExtension manifest version")
    for readme_name in ("README.md", "README.en.md"):
        readme = (ROOT / readme_name).read_text(encoding="utf-8")
        if f"**Version:** `{version}`" not in readme:
            raise ValueError(f"{readme_name} must display manifest version {version}")

    if len(sys.argv) > 2:
        raise SystemExit("Usage: python3 build.py [output-directory]")
    output_dir = Path(sys.argv[1]).resolve() if len(sys.argv) == 2 else ROOT / "dist"

    xpi_path = output_dir / f"darkt-{version}.xpi"
    source_path = output_dir / f"darkt-{version}-source.zip"
    build_if_changed(xpi_path, RUNTIME_FILES)
    build_if_changed(source_path, SOURCE_FILES)


if __name__ == "__main__":
    main()
