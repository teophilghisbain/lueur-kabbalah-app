# Roadmap

Lueur's aim is to bring a little encouragement to people who spend long hours at a screen, with an app that stays light, private and easy to adapt.

This page shows the direction, not a schedule: there are no promised dates. Order within a section reflects priority. To work on something, open an issue first so we can agree on the approach.

## Where things stand

Version 1.0 works on macOS. Its limits today:

- the interface and the bundled phrases are in French only;
- you have to compile the app yourself;
- the overlay appears on the main display only;
- the core logic is tested, the interface is not.

## Next: open to more people

- [ ] **English interface.** Move the interface text, now written directly in the Swift files, into a String Catalog, then translate it.
- [ ] **English phrases.** Support one phrase file per language and choose it from the system language.
- [ ] **Readability.** At the default 35% opacity, text is faint on dark backgrounds. Review the default and respect the system's Increase Contrast setting.
- [ ] **VoiceOver.** Check the menu from end to end and decide how, or whether, phrases should be announced.
- [ ] **A downloadable app.** Sign and notarize releases so nobody needs Xcode. This requires a paid Apple Developer account.

## Later: more personal

- [ ] More languages, including right-to-left ones.
- [ ] Phrase collections on other themes, so the app also suits people with no interest in Kabbalah.
- [ ] Your first name in phrases, through an optional placeholder.
- [ ] An editor inside the app, so changing phrases no longer means editing JSON.
- [ ] A choice of display, text size and shortcut.
- [ ] Quiet hours, and a pause during screen sharing.
- [ ] Homebrew installation, once releases are notarized.

## Exploring

- **Windows and Linux.** The overlay, menu and shortcut rely on macOS frameworks, so each platform needs its own interface. The phrase format could be shared. This needs a maintainer who uses the platform.
- **English names in the code.** Identifiers and comments are in French, which slows down international contributors. Renaming everything is a large change to agree on before anyone starts.

## Not planned

- Accounts, advertising, tracking or analytics.
- Notifications or anything else that demands attention. Lueur should stay easy to ignore.
- Medical or therapeutic claims. Lueur offers kind words, not care.
