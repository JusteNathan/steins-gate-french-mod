# Traduction française — STEINS;GATE

Traduction française non officielle de STEINS;GATE (Steam, appid 412830) : scénario complet, TIPS, interface, SMS et pièces jointes, avec police étendue pour les accents français.

Basée sur le projet [AlpaGit/sg-fr-patch](https://github.com/AlpaGit/sg-fr-patch) v1.0.1 (contenu sous licence CC BY-NC-SA 4.0, voir `CREDITS.md`), complétée : titres de chapitres, tutoriel, libellés de menus, noms de personnages secondaires, crédits et lignes restantes traduits en français.

## Contenu

- **Scénario principal** (Prologue + chapitres 1 à 11) : 100 %.
- **TIPS** : ~99 %.
- **Interface, menus, écrans système** : ~99 %.
- **Pièces jointes** (documents, mémos) : ~92 %.
- **SMS** : ~80 %.
- **Total : scénario, TIPS, SMS, interface et crédits à 100 % (les noms propres, e-mails, titres de morceaux et interjections restent tels quels).**

Traduits aussi dans les images : l'écran titre (JOUER / CHARGER / EXTRA / CONFIG / AIDE, texte sous le logo, « Appuyez sur Entrée », « Changer d'utilisateur actif ») et les boutons de menu rapide (CHARGER, CHARG. RAPIDE, LISTE DES FINS, GALERIE CG, GALERIE SON, GALERIE VIDÉO, SAUVEGARDE).

Non traduits : le reste des textes incrustés dans les images (écran CONFIG, chargement/sauvegarde, galeries, menu en jeu, téléphone, panneaux et écrans d'ordi des décors) et les sous-titres des cinématiques (OP/ED).

Traduction depuis l'anglais officiel (JAST/Nitroplus), pas depuis le japonais.

## Fichiers installés

Le mod remplace deux fichiers de `USRDIR` :

| Fichier | Contenu traduit |
|---|---|
| `script.mpk` | Textes du jeu : scénario, TIPS, SMS, interface, crédits |
| `system.mpk` | Textures système, dont les polices avec accents français |

L'installateur copie les originaux en `script.mpk.orig-FR` et `system.mpk.orig-FR` avant remplacement. La désinstallation les restaure à l'identique.

## Langue

Rien à régler : les textes sont remplacés sur place. Les sauvegardes existantes restent compatibles.

## Installation

- **Windows** : double-clic sur `Traduction-Francaise.bat`, choix `1`.
- **Linux / Steam Deck** : `bash Traduction-Francaise.sh`, choix `1`.

Détection automatique du dossier Steam. Chemin manuel possible : `--path ".../steamapps/common/STEINS;GATE"`.

## Désinstallation

Choix `2` dans le script : restaure les deux fichiers d'origine.

## Compatibilité

- STEINS;GATE Steam (app 412830), Windows ou Linux via Proton.
- Incompatible avec Steins;Gate Elite, Steins;Gate 0, Linear Bounded Phenogram, My Darling's Embrace.
- Aucun fichier exécutable modifié : uniquement des données du jeu.
- Windows et Linux utilisent les mêmes fichiers de mod.
