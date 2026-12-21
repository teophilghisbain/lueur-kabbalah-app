#!/bin/bash
# Compile Lueur et assemble build/Lueur.app.
set -euo pipefail
cd "$(dirname "$0")"

APP="build/Lueur.app"
TEMP="build/en-cours/Lueur.app"

echo "Compilation…"
swift build -c release --product Lueur
BINAIRE="$(swift build -c release --show-bin-path)/Lueur"

# Assemblage à part : en cas d'échec, l'app précédente reste intacte.
rm -rf build/en-cours
mkdir -p "$TEMP/Contents/MacOS" "$TEMP/Contents/Resources"
cp "$BINAIRE" "$TEMP/Contents/MacOS/Lueur"
cp Resources/Info.plist "$TEMP/Contents/Info.plist"
plutil -lint -s "$TEMP/Contents/Info.plist"

for ressource in phrases.json AppIcon.icns MenuBarIcon.png Symboles; do
    if [ -e "Resources/$ressource" ]; then
        cp -R "Resources/$ressource" "$TEMP/Contents/Resources/"
    else
        echo "Attention : Resources/$ressource est absent, l'app utilisera une solution de secours." >&2
    fi
done

# Signature locale (ad hoc). Les attributs étendus la feraient échouer.
xattr -cr "$TEMP"
codesign --force --sign - "$TEMP"
codesign --verify --strict "$TEMP"

rm -rf "$APP"
mv "$TEMP" "$APP"
rmdir build/en-cours
echo "Prêt : $PWD/$APP"
