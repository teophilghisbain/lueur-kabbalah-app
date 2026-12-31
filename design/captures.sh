#!/bin/bash
# Régénère les captures de docs/images à partir des vraies vues de l'app.
# Le calque peut apparaître un court instant à l'écran.
set -euo pipefail
cd "$(dirname "$0")/.."

TEMP="$(mktemp -d)"
trap 'rm -rf "$TEMP"' EXIT
CONTENU="$TEMP/Captures.app/Contents"
mkdir -p "$CONTENU/MacOS" "$TEMP/maison/Library/Application Support" docs/images
cp -R Resources "$CONTENU/Resources"
rm "$CONTENU/Resources/Info.plist"
sed 's/be\.ghisbain\.lueur/be.ghisbain.lueur.captures/; s/<string>Lueur<\/string>/<string>Captures<\/string>/' \
    Resources/Info.plist > "$CONTENU/Info.plist"

CIBLE="$(uname -m)-apple-macosx15.0"
swiftc -swift-version 6 -target "$CIBLE" -parse-as-library -emit-library -static -emit-module \
    -module-name LueurCoeur -emit-module-path "$TEMP/LueurCoeur.swiftmodule" \
    -o "$TEMP/libLueurCoeur.a" Sources/LueurCoeur/*.swift

# Toute l'app, sauf son point d'entrée.
SOURCES=()
for fichier in Sources/Lueur/*.swift; do
    [ "$(basename "$fichier")" = LueurApp.swift ] || SOURCES+=("$fichier")
done
swiftc -swift-version 6 -target "$CIBLE" -parse-as-library -default-isolation MainActor \
    -module-name Captures -I "$TEMP" -L "$TEMP" -lLueurCoeur \
    -o "$CONTENU/MacOS/Captures" design/captures.swift "${SOURCES[@]}"

# Dossier personnel fictif : vos propres phrases ne sont ni lues ni modifiées.
CFFIXED_USER_HOME="$TEMP/maison" "$CONTENU/MacOS/Captures" "$PWD/docs/images"
sips -Z 256 design/AppIcon-1024.png --out docs/images/icon.png > /dev/null
