#!/bin/bash
# Compile Lueur si nécessaire, puis la (re)lance.
set -euo pipefail
cd "$(dirname "$0")"

APP="build/Lueur.app"

if [ ! -d "$APP" ] || [ -n "$(find Package.swift Sources Resources build.sh -newer "$APP/Contents/_CodeSignature/CodeResources" -print -quit)" ]; then
    ./build.sh
fi

# Ferme une instance déjà lancée, et elle seule.
instances() {
    pgrep -U "$UID" -x Lueur | while read -r pid; do
        case "$(ps -o comm= -p "$pid")" in
            */Lueur.app/Contents/MacOS/Lueur) echo "$pid" ;;
        esac
    done || true
}
for pid in $(instances); do kill "$pid" 2>/dev/null || true; done
for _ in $(seq 50); do
    [ -z "$(instances)" ] && break
    sleep 0.1
done
if [ -n "$(instances)" ]; then
    echo "L'instance précédente de Lueur ne répond pas. Quittez-la, puis relancez ce script." >&2
    exit 1
fi

open "$APP"
echo "Lueur est lancée : son icône se trouve dans la barre de menus."
