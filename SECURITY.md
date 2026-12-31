# Security policy

## Reporting a problem

Please do not open a public issue for a security problem. Use the
[private reporting form](https://github.com/teophilghisbain/lueur-kabbalah-app/security/advisories/new)
instead, in English or French. Say what you found, how to reproduce it, and which macOS version you use.

Lueur is maintained by one person in their spare time, so there is no guaranteed response time.

## Supported versions

Fixes go to the `main` branch only.

## What Lueur can access

This helps you judge what counts as a security problem:

- **Network:** Lueur contains no networking code. It sends and downloads nothing.
- **Files:** it reads and writes `~/Library/Application Support/Lueur/`, and stores its settings in macOS preferences.
- **Pointer:** it reads the pointer's position to fade out when you come close. The position is neither stored nor logged.
- **Keyboard:** it registers one global shortcut, Ctrl+Option+L. It does not listen to other keys and does not ask for Accessibility permission.
- **Sandbox:** the app is not sandboxed, and it is signed locally rather than notarized by Apple.
