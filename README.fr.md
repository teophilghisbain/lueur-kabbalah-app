<div align="center">

<img src="docs/images/icon.png" width="112" alt="">

# Lueur

**Un peu de lumière dans un coin de votre écran.**

Lueur est une petite app Mac open source qui affiche des phrases encourageantes pendant que vous travaillez, sans jamais vous gêner.

[![CI](https://github.com/teophilghisbain/lueur-kabbalah-app/actions/workflows/ci.yml/badge.svg)](https://github.com/teophilghisbain/lueur-kabbalah-app/actions/workflows/ci.yml)
[![Licence : MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)
![macOS 15+](https://img.shields.io/badge/macOS-15%2B-lightgrey.svg)

[English](README.md) · **Français**

<img src="docs/images/hero.png" width="820" alt="Le calque de Lueur en bas à droite d'un bureau, sous une fenêtre de document : « La chance marche à tes côtés. », avec une étoile à gauche et des lettres hébraïques à droite.">

<sub>Le calque, ici à 80 % d'opacité sur un bureau illustré.</sub>

</div>

## Pourquoi Lueur ?

Nous sommes nombreux à passer de longues heures devant un écran. Lueur en réserve un tout petit coin à un mot bienveillant : pas de notification, pas de compte, rien à faire.

Les phrases fournies s'inspirent de la kabbale et parlent de chance, d'abondance, de protection, de réussite et de confiance. Elles se trouvent dans un simple fichier texte : vous pouvez les remplacer par les vôtres, dans n'importe quelle langue.

## Fonctions

- **Toujours là :** le calque reste au-dessus des autres apps, sur tous les bureaux et en plein écran.
- **Jamais gênant :** les clics passent au travers, et il s'efface quand le pointeur s'approche.
- **Réglable :** choisissez le coin, l'opacité et le rythme des phrases, de 30 secondes à 1 heure.
- **À votre image :** modifiez les phrases et ajoutez des symboles. Tout est pris en compte dès l'enregistrement.
- **Privé :** aucun code réseau, aucun suivi, aucune autorisation Accessibilité.
- **Léger :** du Swift natif, sans dépendance tierce. Le minuteur s'arrête quand le calque est masqué ou l'écran en veille.

## Captures d'écran

<div align="center">

<img src="docs/images/gallery.png" width="748" alt="Six phrases, chacune avec un symbole doré : source, arbre de vie, hamsa, grenade, menorah et couronne.">

<sub>Six des 46 phrases</sub>

<br><br>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/images/menu-dark.png">
  <img src="docs/images/menu-light.png" width="290" alt="Le menu de Lueur : afficher le calque, phrase suivante, coin, opacité, intervalle, fichier de phrases, lancement au démarrage, quitter.">
</picture>

<sub>Le menu, ouvert depuis la barre de menus</sub>

<br><br>

<img src="docs/images/opacity.png" width="848" alt="La même phrase à 15 %, 35 % et 80 % d'opacité, sur fond clair et sur fond sombre.">

<sub>Opacité minimale, par défaut et maximale</sub>

</div>

## Installer

Il n'y a pas encore de version à télécharger : vous compilez Lueur sur votre Mac, en deux commandes. Il faut macOS 15 ou plus récent et [Xcode](https://apps.apple.com/app/xcode/id497799835) 26 ou plus récent.

```sh
git clone https://github.com/teophilghisbain/lueur-kabbalah-app.git
cd lueur-kabbalah-app
./build.sh    # crée build/Lueur.app
./run.sh      # lance l'app
```

L'icône de Lueur apparaît dans la barre de menus. L'app n'est visible ni dans le Dock ni dans Cmd+Tab.

Pour la garder, quittez Lueur, copiez `build/Lueur.app` dans le dossier Applications et ouvrez-la de là. Faites-le avant d'activer « Lancer au démarrage », pour que macOS retienne le bon emplacement.

<details>
<summary>Versions testées et autres Mac</summary>

Lueur a été développée avec macOS 27.2.1, Xcode 27.3 et Swift 6.4.4. Les versions plus anciennes devraient convenir à partir de macOS 15 et Xcode 26, mais n'ont pas été essayées à la main.

L'app est signée localement, sans compte développeur Apple. macOS peut bloquer une copie transférée sur un autre Mac : le plus simple est de l'y recompiler.

</details>

## Utiliser

Cliquez sur l'icône dans la barre de menus :

| Dans le menu | Effet |
| --- | --- |
| Afficher le calque | Montre ou cache le calque |
| Phrase suivante | Passe à une autre phrase |
| Coin | Choisit un coin de l'écran principal (en bas à droite par défaut) |
| Opacité | De 15 % à 80 % (35 % par défaut) |
| Changer après | Temps entre deux phrases (5 minutes par défaut) |
| Ouvrir le fichier de phrases | Ouvre le fichier à modifier |
| Lancer au démarrage | Ouvre Lueur à l'ouverture de session |
| Quitter Lueur | Ferme l'app |

**Ctrl+Option+L** affiche ou masque le calque depuis n'importe quelle app.

## Personnaliser

Choisissez « Ouvrir le fichier de phrases » dans le menu, ou ouvrez `~/Library/Application Support/Lueur/phrases.json` :

```json
{
  "version": 1,
  "phrases": [
    { "texte": "La chance marche à tes côtés.", "lettres": "מזל", "symbole": "etoile" },
    { "texte": "Je fais confiance, et le chemin s’éclaire." }
  ]
}
```

| Champ | Contenu |
| --- | --- |
| `texte` | La phrase. Restez sous 70 caractères pour tenir sur deux lignes. |
| `lettres` | Facultatif : quelques lettres hébraïques. |
| `symbole` | Facultatif : `arbre-de-vie`, `hamsa`, `etoile`, `menorah`, `grenade`, `couronne`, `source` ou `etincelle`. |

Séparez les phrases par une virgule, sans en mettre après la dernière, et gardez les guillemets droits (`"`). En cas d'erreur, Lueur conserve les dernières phrases valides et explique le problème en bas de son menu. Les mises à jour n'écrasent jamais votre fichier.

**Ajouter un symbole :** placez un PNG, dessiné en noir sur fond transparent, dans `~/Library/Application Support/Lueur/Symboles/`. Pour `soleil.png`, écrivez `"symbole": "soleil"`.

**Retrouver les phrases d'origine :** quittez Lueur, renommez ou supprimez `phrases.json`, puis relancez Lueur.

## Désinstaller

1. Dans le menu, désactivez « Lancer au démarrage », puis quittez Lueur.
2. Mettez `Lueur.app` à la corbeille.
3. Pour supprimer aussi vos phrases et vos symboles, supprimez `~/Library/Application Support/Lueur/`.
4. Pour effacer les réglages, tapez `defaults delete be.ghisbain.lueur` dans le Terminal.

## Participer

Lueur est un jeune projet et il y a de la place pour vous, que vous programmiez ou non : proposez une phrase, traduisez, signalez un bug ou développez une fonction. Vous pouvez écrire en français partout. Les documents ci-dessous sont en anglais.

- [Guide de contribution](CONTRIBUTING.md)
- [Feuille de route](ROADMAP.md)
- [Issues](https://github.com/teophilghisbain/lueur-kabbalah-app/issues) : bugs, idées et questions
- [Journal des changements](CHANGELOG.md), [code de conduite](CODE_OF_CONDUCT.md) et [sécurité](SECURITY.md)

## À propos des phrases

Ce sont des affirmations inspirées de notions de la kabbale, pas des citations, sauf les deux entre guillemets : Genèse 1, 3 et Psaume 23, 1. Les associations entre certains groupes de trois lettres (les « 72 Noms ») et un thème viennent surtout d'usages modernes et varient selon les sources.

Lueur offre des encouragements. Elle ne remplace pas un suivi médical ou psychologique.

## Licence

[MIT](LICENSE) © 2026 Téophil Ghisbain. Vous pouvez utiliser, modifier et partager Lueur librement, à condition de conserver la mention de licence.
