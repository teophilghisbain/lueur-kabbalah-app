# Changelog

Notable changes to Lueur. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## Unreleased

### Added

- MIT license, contribution guide, roadmap, code of conduct and security policy.
- English README; the French one is now `README.fr.md`.
- Tests that check the bundled phrases: length, duplicates and symbols.
- Continuous integration on GitHub Actions.
- `design/captures.sh`, which regenerates the README images from the app's real views.

### Changed

- The bundled phrases no longer address one person by name. Existing phrase files are left untouched.

## 1.0 (2026-12-22)

First public version of the source code.

- Click-through overlay, shown above other apps, on all desktops and in full screen.
- Fades out when the pointer comes close.
- Menu bar settings: corner, opacity, interval, launch at login.
- Global shortcut Ctrl+Option+L.
- 46 phrases in French and 8 symbols, editable through a JSON file that reloads on save.
