# Lueur

Lueur affiche dans un coin de l'écran un petit calque discret avec des phrases positives inspirées de la kabbale : prospérité, chance, abondance, protection, réussite, confiance.

- Le calque reste visible par-dessus les autres apps, sur tous les bureaux et en plein écran.
- Les clics passent au travers : il ne gêne jamais ce qui se trouve dessous.
- Il s'efface en fondu quand le pointeur s'approche à moins de 80 px, puis réapparaît quand il s'éloigne.
- L'app vit dans la barre de menus. Elle n'apparaît ni dans le Dock ni dans Cmd+Tab.
- Aucune autorisation Accessibilité n'est nécessaire.

## Compiler et lancer

Il faut un Mac avec Xcode installé. Le projet a été réalisé avec macOS 27.2.1, Xcode 27.3 et Swift 6.4.4 ; les versions plus anciennes n'ont pas été testées.

Ouvrez le Terminal, placez-vous dans le dossier du projet, puis :

```sh
./build.sh   # compile et crée build/Lueur.app
./run.sh     # lance l'app
```

Il n'y a rien à faire dans Xcode.

## Installer

1. Compilez avec `./build.sh`.
2. Si Lueur est déjà ouverte, quittez-la depuis son menu.
3. Copiez `build/Lueur.app` dans le dossier Applications.
4. Ouvrez Lueur depuis Applications.

Faites cette copie avant d'activer « Lancer au démarrage », pour que macOS retienne le bon emplacement.

L'app est compilée sur votre Mac et signée localement (signature « ad hoc »), sans compte développeur Apple. Sur un autre Mac, macOS peut la bloquer : le plus simple est de l'y recompiler.

## Le menu

Cliquez sur l'icône de Lueur dans la barre de menus :

| Commande | Effet |
| --- | --- |
| Afficher / Masquer le calque | Montre ou cache le calque |
| Phrase suivante | Passe tout de suite à une autre phrase |
| Coin d'affichage | Choisit l'un des quatre coins (en bas à droite par défaut) |
| Opacité | De 15 % à 80 % (35 % par défaut) |
| Intervalle de changement | Règle le temps entre deux phrases |
| Ouvrir le fichier de phrases | Ouvre le fichier à modifier |
| Lancer au démarrage | Ouvre Lueur à l'ouverture de session |
| Quitter | Ferme l'app |

Les réglages sont conservés d'un lancement à l'autre.

**Raccourci :** Ctrl+Option+L affiche ou masque le calque depuis n'importe quelle app.

## Modifier les phrases

Choisissez « Ouvrir le fichier de phrases » dans le menu. Le fichier se trouve ici :

```
~/Library/Application Support/Lueur/phrases.json
```

Lueur l'y copie au premier lancement et ne l'écrase plus ensuite. Vos changements sont pris en compte dès l'enregistrement. Si le fichier contient une erreur, Lueur garde les dernières phrases valides et l'indique en bas de son menu.

Exemple complet :

```json
{
  "version": 1,
  "phrases": [
    { "texte": "La chance marche à tes côtés.", "lettres": "מזל", "symbole": "etoile" },
    { "texte": "Je fais confiance, et le chemin s’éclaire." }
  ]
}
```

- `texte` : obligatoire, 70 caractères au maximum de préférence, pour tenir sur deux lignes.
- `lettres` : facultatif, quelques lettres hébraïques.
- `symbole` : facultatif, parmi `arbre-de-vie`, `hamsa`, `etoile`, `menorah`, `grenade`, `couronne`, `source`, `etincelle`.

Séparez les phrases par une virgule, sans en mettre après la dernière. Utilisez des guillemets droits (`"`) autour des noms et des valeurs.

### Ajouter un symbole

Placez une image PNG, dessin noir sur fond transparent, dans :

```
~/Library/Application Support/Lueur/Symboles/
```

Indiquez ensuite son nom sans l'extension : pour `soleil.png`, écrivez `"symbole": "soleil"`.

### Retrouver les phrases d'origine

1. Quittez Lueur.
2. Dans le Finder, choisissez Aller > Aller au dossier… et saisissez `~/Library/Application Support/Lueur/`.
3. Renommez `phrases.json` pour garder vos phrases, ou mettez-le à la corbeille.
4. Relancez Lueur : elle recopie le fichier d'origine.

## Désinstaller

1. Dans le menu de Lueur, désactivez « Lancer au démarrage », puis quittez l'app.
2. Mettez `Lueur.app` à la corbeille.
3. Pour supprimer aussi vos phrases et vos symboles, mettez à la corbeille le dossier `~/Library/Application Support/Lueur/`.
4. Pour effacer aussi les réglages, tapez dans le Terminal : `defaults delete be.ghisbain.lueur`.

## Contenu du projet

- `Sources/` : le code Swift, réparti en petits fichiers (calque, contenu, réglages, menu).
- `Resources/` : les phrases d'origine et les images.
- `build.sh` et `run.sh` : compilation et lancement.

Modifier `Resources/phrases.json` ne change que les phrases fournies à une nouvelle installation, après recompilation. Pour vos phrases de tous les jours, utilisez le fichier indiqué plus haut.

## À propos des phrases

Ce sont des affirmations inspirées de notions de la kabbale, pas des citations, sauf celles entre guillemets : Genèse 1, 3 et Psaume 23, 1. Les associations entre certains groupes de trois lettres (les « 72 Noms ») et un thème viennent surtout d'usages modernes et varient selon les sources.
