#!/usr/bin/env python3
"""Produit Resources/ à partir des images de design/sources (Pillow + numpy requis).

Usage : python3 design/convertir.py
"""
import subprocess
import tempfile
from pathlib import Path

import numpy as np
from PIL import Image

DESIGN = Path(__file__).resolve().parent
SOURCES = DESIGN / "sources"
RESSOURCES = DESIGN.parent / "Resources"
SYMBOLES = ["arbre-de-vie", "hamsa", "etoile", "menorah",
            "grenade", "couronne", "source", "etincelle"]


def gabarit(source, cote, marge):
    """Noir pur, alpha = 1 - luminance, rogné puis centré dans un carré."""
    lum = np.asarray(Image.open(source).convert("L"), dtype=float) / 255
    # Les seuils éliminent le léger bruit du fond blanc et des aplats noirs.
    alpha = np.clip((0.92 - lum) / (0.92 - 0.08), 0, 1)
    masque = Image.fromarray((alpha * 255).round().astype("uint8"))
    masque = masque.crop(masque.point(lambda v: 255 if v > 40 else 0).getbbox())
    utile = cote - 2 * marge
    echelle = utile / max(masque.size)
    taille = [max(1, round(d * echelle)) for d in masque.size]
    masque = masque.resize(taille, Image.LANCZOS)
    toile = Image.new("L", (cote, cote), 0)
    toile.paste(masque, ((cote - taille[0]) // 2, (cote - taille[1]) // 2))
    image = Image.new("RGBA", (cote, cote), (0, 0, 0, 0))
    image.putalpha(toile)
    return image


def icone_app():
    """Carré arrondi continu de 824 px centré dans 1024 px (grille macOS)."""
    corps, sur = 824, 4
    n = corps * sur
    axe = np.abs((np.arange(n) + 0.5) / n * 2 - 1) ** 5
    forme = (axe[:, None] + axe[None, :] <= 1).astype("uint8") * 255
    masque = Image.fromarray(forme).resize((corps, corps), Image.BOX)
    art = Image.open(SOURCES / "appicon.png").convert("RGB")
    art = art.resize((corps, corps), Image.LANCZOS).convert("RGBA")
    art.putalpha(masque)
    maitre = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    maitre.paste(art, (100, 100))
    return maitre


def main():
    (RESSOURCES / "Symboles").mkdir(parents=True, exist_ok=True)
    for nom in SYMBOLES:
        gabarit(SOURCES / f"{nom}.png", 256, 14).save(
            RESSOURCES / "Symboles" / f"{nom}.png")
    gabarit(SOURCES / "menubar.png", 72, 6).save(RESSOURCES / "MenuBarIcon.png")

    maitre = icone_app()
    maitre.save(DESIGN / "AppIcon-1024.png")
    with tempfile.TemporaryDirectory() as tmp:
        jeu = Path(tmp) / "AppIcon.iconset"
        jeu.mkdir()
        for pt in (16, 32, 128, 256, 512):
            for facteur, suffixe in ((1, ""), (2, "@2x")):
                px = pt * facteur
                maitre.resize((px, px), Image.LANCZOS).save(
                    jeu / f"icon_{pt}x{pt}{suffixe}.png")
        subprocess.run(["iconutil", "-c", "icns", str(jeu), "-o",
                        str(RESSOURCES / "AppIcon.icns")], check=True)


if __name__ == "__main__":
    main()
