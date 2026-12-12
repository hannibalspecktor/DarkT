# AMO release checklist

Materials in this folder are preparation only; no AMO submission has been made.

## Before submission

- [ ] Confirm the add-on name and `darkt` AMO slug are available.
- [ ] Use the public developer account and complete its profile.
- [ ] Use only the current version 1.5 package and the new add-on ID from
      `manifest.json`; do not reuse the deleted submission's files or ID.
- [ ] Use **Upload a New Add-on** and submit it as an extension, not a theme.
      DarkT is a WebExtension that uses Firefox's Theme API, not a static theme.
- [ ] Upload `dist/darkt-1.5.xpi` for signing.
- [ ] Attach the matching `dist/darkt-1.5-source.zip` to this version's source-code field for review.
- [ ] Publish `dist/darkt-1.5-source.zip` at a public URL alongside the XPI and link it from the add-on/project page; the AMO reviewer source upload is not a public source download.
- [ ] Select GNU General Public License v3 only (`GPL-3.0-only`).
- [ ] Set English as the default listing language and add the German localization.
- [ ] Paste summaries and descriptions from `description.en.md` and `description.de.md`.
- [ ] Add release notes from `release-notes.en.md` and `release-notes.de.md`.
- [ ] Select the Appearance category and review the prepared tags in `metadata.json`.
- [ ] Select Firefox Desktop only; minimum version 140 is declared in the manifest.
- [ ] Declare no data collection. The manifest already uses `required: ["none"]`.
- [ ] Upload the four 1280 × 800 preview screenshots and add their localized captions.
- [ ] Add a support email or support URL in the AMO listing; none is invented in this package.
- [ ] Review the permission explanations and privacy statements before submitting.
- [ ] Run the build and Firefox tests described in the project README.

## Artifacts

- Installable add-on: `dist/darkt-1.5.xpi`
- Matching source/build archive: `dist/darkt-1.5-source.zip`
- Localized listing copy: `description.en.md`, `description.de.md`
- Privacy text: `privacy.en.md`, `privacy.de.md`
- Listing fields and screenshot captions: `metadata.json`
- Screenshots: `screenshots/`

AMO validates and signs the submitted XPI. Do not upload the unpacked folder as the add-on.
