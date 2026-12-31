# Contributing to Lueur

Thank you for your interest! You can write in **English or French** everywhere in this project. *Les contributions en français sont les bienvenues.*

By taking part, you agree to follow the [code of conduct](CODE_OF_CONDUCT.md).

## Ways to help

**Without coding**

- [Suggest a phrase, a correction or a translation](https://github.com/teophilghisbain/lueur-kabbalah-app/issues/new?template=phrase.yml).
- [Report a bug](https://github.com/teophilghisbain/lueur-kabbalah-app/issues/new?template=bug_report.yml).
- Check the Hebrew words and the notions they refer to.

**With code**

- Pick something from the [roadmap](ROADMAP.md) or an open issue.
- For anything larger than a small fix, open an issue before you start. It avoids wasted work if the idea doesn't fit.

Security problems go through the [private form](SECURITY.md), never a public issue.

## Set up

You need a Mac with Xcode 26 or later (Swift 6.2 or later). There are no dependencies to install.

```sh
git clone https://github.com/teophilghisbain/lueur-kabbalah-app.git
cd lueur-kabbalah-app
swift test    # run the tests
./run.sh      # build if needed, then launch the app
```

`./run.sh` quits any copy of Lueur that is already running, including one in Applications. Your settings and your phrase file are shared between the two copies.

## Find your way around

| Path | Contents |
| --- | --- |
| `Sources/LueurCoeur/` | Logic without interface: phrases, random draw, corners, pointer distance. Covered by tests. |
| `Sources/Lueur/` | The app: overlay, menu, settings, shortcut, file watching. |
| `Tests/LueurCoeurTests/` | Tests, written with Swift Testing. |
| `Resources/` | Bundled phrases, symbols and icons. |
| `design/` | Source images and the scripts that produce icons and screenshots. |

`ModeleApp.swift` is the best place to start reading: it connects all the other parts.

The code is written in French. These words cover most of it:

| French | English | French | English |
| --- | --- | --- | --- |
| `calque` | overlay | `phrase` | phrase |
| `coin` | corner | `lettres` | letters |
| `réglages` | settings | `symbole` | symbol |
| `minuteur` | timer | `tirage` | random draw |
| `raccourci` | shortcut | `pointeur` | pointer |
| `démarrage` | startup | `fichier` | file |
| `cœur` | core | `surveillance` | watching |

Please keep new names in French for now, so the code stays consistent. If that is hard for you, open the pull request anyway and we will sort out the names together.

## Add or edit phrases

Bundled phrases live in `Resources/phrases.json`:

```json
{"texte": "La chance marche à tes côtés.", "lettres": "מזל", "symbole": "etoile"}
```

A good phrase:

- fits in 70 characters, so it stays on two lines;
- is kind and gives no orders, makes no one feel guilty and promises no cure;
- speaks to anyone, whatever their gender, beliefs or situation;
- gives its source if it is a quotation.

`lettres` and `symbole` are optional. A new symbol is a black drawing on a transparent background, saved as a PNG in `Resources/Symboles/`. You must have the right to share it under the project's license.

`swift test` checks length, duplicates and symbol names. To see your phrases in the app, add them to `~/Library/Application Support/Lueur/phrases.json`: the bundled file is only copied on first launch.

## Code guidelines

- Keep Lueur light: no third-party dependencies, and no polling when macOS can send an event instead.
- Lueur must never take focus, block a click or ask for an extra permission.
- Put logic that doesn't need the interface in `LueurCoeur`, with a test.
- Comments explain why, not what.
- Respect accessibility settings such as Reduce Motion.

## Open a pull request

1. Fork the repository and create a branch.
2. Make one change per pull request; small ones are reviewed sooner.
3. Run `swift test`, and try the app if you changed code.
4. If the change is visible, run `./design/captures.sh` to refresh the images in `docs/images/`. The overlay may flash on screen for a moment.
5. Open the pull request and fill in the template.

AI-assisted contributions are welcome if you have read, understood and tested what you submit.

Lueur is maintained by one person in their spare time, so a reply can take a while. A polite reminder is fine.

## License

Contributions are published under the [MIT license](LICENSE), like the rest of the project.
