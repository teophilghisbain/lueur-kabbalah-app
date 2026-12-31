<div align="center">

<img src="docs/images/icon.png" width="112" alt="">

# Lueur

**A little light in the corner of your screen.**

Lueur is a small, open-source Mac app that shows encouraging phrases while you work, without ever getting in your way.

[![CI](https://github.com/teophilghisbain/lueur-kabbalah-app/actions/workflows/ci.yml/badge.svg)](https://github.com/teophilghisbain/lueur-kabbalah-app/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
![macOS 15+](https://img.shields.io/badge/macOS-15%2B-lightgrey.svg)

**English** · [Français](README.fr.md)

<img src="docs/images/hero.png" width="820" alt="The Lueur overlay in the bottom-right corner of a desktop, below a document window. It reads “La chance marche à tes côtés.”, with a star on the left and Hebrew letters on the right.">

<sub>“Luck walks beside you.” The overlay is shown here at 80% opacity on an illustrated desktop.</sub>

</div>

## Why Lueur?

Many of us spend long hours in front of a screen. Lueur (French for “glow”) uses a tiny part of it for a kind word: no notification, no account, nothing to do.

The bundled phrases draw on Kabbalah and speak of luck, abundance, protection, success and confidence. They live in a plain text file, so you can replace them with your own, in any language.

> [!NOTE]
> The interface and the bundled phrases are in French for now. An English version comes first on the [roadmap](ROADMAP.md), and [help is welcome](CONTRIBUTING.md).

## Features

- **Always there:** stays above other apps, on every desktop and in full screen.
- **Never in the way:** clicks go straight through, and the overlay fades out when your pointer comes close.
- **Yours to adjust:** choose the corner, the opacity and how often the phrase changes, from every 30 seconds to every hour.
- **Your own words:** edit the phrases and add symbols. Changes appear as soon as you save.
- **Private:** no networking code, no tracking, no Accessibility permission.
- **Light:** native Swift with no third-party dependencies. The timer stops when the overlay is hidden or the display sleeps.

## Screenshots

<div align="center">

<img src="docs/images/gallery.png" width="748" alt="Six phrases in French, each with a golden symbol: spring, tree of life, hamsa, pomegranate, menorah and crown.">

<sub>Six of the 46 phrases</sub>

<br><br>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/menu-dark.png">
  <img src="docs/images/menu-light.png" width="290" alt="The Lueur menu, in French: show the overlay, next phrase, corner, opacity, interval, open the phrase file, launch at login, quit.">
</picture>

<sub>The menu, opened from the menu bar</sub>

<br><br>

<img src="docs/images/opacity.png" width="848" alt="The same phrase at 15%, 35% and 80% opacity, on a light and a dark background.">

<sub>Lowest, default and highest opacity</sub>

</div>

## Install

There is no ready-made download yet: you build Lueur on your Mac, with two commands. You need macOS 15 or later and [Xcode](https://apps.apple.com/app/xcode/id497799835) 26 or later.

```sh
git clone https://github.com/teophilghisbain/lueur-kabbalah-app.git
cd lueur-kabbalah-app
./build.sh    # creates build/Lueur.app
./run.sh      # launches it
```

Lueur's icon appears in the menu bar. The app shows up neither in the Dock nor in Cmd+Tab.

To keep it, quit Lueur, copy `build/Lueur.app` to your Applications folder and open it from there. Do this before you turn on launch at login, so macOS remembers the right location.

<details>
<summary>Tested versions and other Macs</summary>

Lueur was developed with macOS 27.2.1, Xcode 27.3 and Swift 6.4.4. Older versions should work from macOS 15 and Xcode 26, but have not been tried by hand.

The app is signed locally, without an Apple Developer account. macOS may block a copy moved to another Mac; building it there is the simplest solution.

</details>

## Use

Click the icon in the menu bar:

| In the menu | What it does |
| --- | --- |
| Afficher le calque | Shows or hides the overlay |
| Phrase suivante | Moves on to another phrase |
| Coin | Picks a corner of the main display (bottom right by default) |
| Opacité | From 15% to 80% (35% by default) |
| Changer après | Time between phrases (5 minutes by default) |
| Ouvrir le fichier de phrases | Opens the phrase file |
| Lancer au démarrage | Opens Lueur when you log in |
| Quitter Lueur | Quits the app |

**Ctrl+Option+L** shows or hides the overlay from any app.

## Make it yours

Choose *Ouvrir le fichier de phrases* in the menu, or open `~/Library/Application Support/Lueur/phrases.json`:

```json
{
  "version": 1,
  "phrases": [
    { "texte": "Good things are on their way.", "symbole": "etoile" },
    { "texte": "La chance marche à tes côtés.", "lettres": "מזל", "symbole": "etoile" }
  ]
}
```

| Field | Contents |
| --- | --- |
| `texte` | The phrase. Keep it under 70 characters so it fits on two lines. |
| `lettres` | Optional: a few Hebrew letters. |
| `symbole` | Optional: `arbre-de-vie` (tree of life), `hamsa`, `etoile` (star), `menorah`, `grenade` (pomegranate), `couronne` (crown), `source` (spring) or `etincelle` (spark). |

If the file contains a mistake, Lueur keeps the last valid phrases and explains the problem at the bottom of its menu. Updates never overwrite your file.

**Add a symbol:** put a PNG, drawn in black on a transparent background, in `~/Library/Application Support/Lueur/Symboles/`. For `sun.png`, write `"symbole": "sun"`.

**Restore the original phrases:** quit Lueur, rename or delete `phrases.json`, then open Lueur again.

## Uninstall

1. In the menu, turn off *Lancer au démarrage*, then quit Lueur.
2. Move `Lueur.app` to the Trash.
3. To remove your phrases and symbols too, delete `~/Library/Application Support/Lueur/`.
4. To clear the settings, run `defaults delete be.ghisbain.lueur`.

## Take part

Lueur is a young project and there is room for you, whether or not you write code: suggest a phrase, translate, report a bug or build a feature.

- [Contribution guide](CONTRIBUTING.md): how to get started, with a glossary for the French code
- [Roadmap](ROADMAP.md): where the project is heading
- [Issues](https://github.com/teophilghisbain/lueur-kabbalah-app/issues): bugs, ideas and questions
- [Changelog](CHANGELOG.md), [code of conduct](CODE_OF_CONDUCT.md) and [security policy](SECURITY.md)

## About the phrases

The phrases are affirmations inspired by notions from Kabbalah, not quotations, except the two in quotation marks: Genesis 1:3 and Psalm 23:1. The links between some three-letter groups (the “72 Names”) and a theme come mostly from modern usage and vary between sources.

Lueur offers encouragement. It is not a substitute for medical or psychological care.

## License

[MIT](LICENSE) © 2026 Téophil Ghisbain. You may use, change and share Lueur freely, as long as you keep the license notice.
