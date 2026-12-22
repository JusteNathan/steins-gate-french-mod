# Traduction française — STEINS;GATE

[FR] Traduction française de STEINS;GATE : scénario complet (Prologue + chapitres 1 à 11), TIPS, interface, SMS et pièces jointes, avec police étendue pour les accents. Installation en une minute, désinstallation propre, fichiers d'origine sauvegardés.

**Téléchargement :** [LIEN DU MOD — à coller ici]

---

## Ce que contient le mod

Deux fichiers, à placer dans le dossier `USRDIR` du jeu :

- `script.mpk` — textes du jeu (scénario, TIPS, SMS, interface, crédits)
- `system.mpk` — textures système, dont les polices avec accents français

L'installateur sauvegarde les originaux en `script.mpk.orig-FR` et `system.mpk.orig-FR` avant remplacement. La désinstallation les restaure à l'identique.

Rien à régler dans le jeu : les textes sont remplacés sur place. Les sauvegardes existantes restent compatibles.

---

## Ce qui est traduit

| Contenu | Statut |
|---|---|
| Scénario principal (Prologue + chapitres 1 à 11) | Traduit (100 %) |
| TIPS (encyclopédie du jeu) | Traduit (~99 %) |
| Interface, menus, écrans système | Traduit (~99 %) |
| Pièces jointes (documents, photos, mémos) | Traduit (~92 %) |
| SMS | Traduit |
| Titres de chapitres, tutoriel, menus, noms de personnages, crédits | Traduit |

**Total : textes du jeu en français (les noms propres, adresses e-mail, titres de morceaux et interjections restent tels quels).**

Traduits aussi dans les images : écran titre (JOUER / CHARGER / EXTRA / CONFIG / AIDE, texte sous le logo, « Appuyez sur Entrée ») et boutons de menu rapide (CHARGER, CHARG. RAPIDE, LISTE DES FINS, GALERIE CG, GALERIE SON, GALERIE VIDÉO, SAUVEGARDE).

Non traduits : le reste des textes incrustés dans les images (écran CONFIG, chargement/sauvegarde, galeries, menu en jeu, téléphone, panneaux et écrans d'ordi des décors) et les sous-titres des cinématiques (OP/ED).

Traduction depuis l'anglais officiel (JAST/Nitroplus), pas depuis le japonais. Le glossaire est cohérent d'un bout à l'autre (Reading Steiner, Lignes du monde, Convergence, D-mail, SERN, Lab Member, Future Gadget Lab, Hououin Kyouma…).

---

## Installation — Windows (recommandé)

1. Décompressez l'archive du mod dans un dossier, par exemple `Documents\SG-FR`.
2. Fermez STEINS;GATE s'il est ouvert.
3. Double-cliquez sur **`Traduction-Francaise.bat`**.
4. Le script détecte tout seul le dossier du jeu. Tapez **`1`** puis **Entrée** pour installer.
5. Lancez le jeu par Steam.

« Traduction francaise installee dans : ... » = c'est bon.

### Installation manuelle (si le script échoue)

1. Dans Steam : clic droit sur **STEINS;GATE** → **Gérer** → **Parcourir les fichiers locaux**.
2. Ouvrez `USRDIR`.
3. Renommez `script.mpk` en `script.mpk.orig-FR` et `system.mpk` en `system.mpk.orig-FR`.
4. Copiez les fichiers `script.mpk` et `system.mpk` du dossier `mod` dans `USRDIR`.
5. Lancez le jeu.

### Le jeu est sur un autre disque ?

Le script lit les bibliothèques Steam et trouve le jeu où qu'il soit. S'il ne le trouve pas, lancez :

```
Traduction-Francaise.bat install --path "D:\SteamLibrary\steamapps\common\STEINS;GATE"
```

---

## Installation — Linux / Steam Deck

1. Décompressez l'archive du mod.
2. Ouvrez un terminal dans ce dossier.
3. Fermez le jeu, puis lancez :

```
bash Traduction-Francaise.sh
```

4. Tapez **`1`** puis **Entrée** pour installer.
5. Lancez le jeu.

Sans menu :

```
bash Traduction-Francaise.sh install
bash Traduction-Francaise.sh uninstall
bash Traduction-Francaise.sh status
```

Chemin manuel si besoin :

```
bash Traduction-Francaise.sh install --path "/chemin/.../steamapps/common/STEINS;GATE"
```

---

## Désinstallation

Relancez le script et choisissez **`2`** (Désinstaller). Les deux originaux sont restaurés depuis `USRDIR/*.orig-FR`.

Si les sauvegardes d'origine ont été perdues : **Steam → STEINS;GATE → Propriétés → Fichiers installés → Vérifier l'intégrité des fichiers du jeu**.

---

## Vérifier l'installation

Choix **`3`** (État). Le script affiche pour chaque fichier :

- « installe (identique au mod) » : tout va bien.
- « original (mod non installe) » : le fichier d'origine est en place.
- « different du mod (original, ou jeu mis a jour) » : une mise à jour Steam a changé le jeu ; le mod doit être refait.

Tailles attendues : `script.mpk` 6 828 048 octets (~6,5 Mo), `system.mpk` 133 601 432 octets (~127 Mo).

---

## En cas de problème

**Les textes sont toujours en anglais**
- Fermez le jeu et vérifiez l'état avec le script (choix 3), ou la taille de `USRDIR/script.mpk`.

**« Le jeu est lance »**
- Fermez complètement STEINS;GATE et relancez le script.

**« Jeu introuvable automatiquement »**
- Passez le dossier STEINS;GATE avec `--path "chemin complet"`.

**Accents légèrement décalés dans les TIPS ou les SMS**
- Limite connue de la police étendue ; le texte reste lisible.

**Après une mise à jour Steam**
- Vérifiez l'état (choix 3). Si un fichier est « different du mod », désinstallez puis réinstallez. La vérification d'intégrité des fichiers dans Steam remet aussi le jeu en anglais.

---

## Bon à savoir

- Aucun fichier d'origine n'est perdu : ils sont copiés en `.orig-FR` avant remplacement.
- Le mod ne change que les textes et la police : ni le son, ni les contrôles, ni la progression.
- Aucun fichier exécutable n'est modifié : uniquement deux archives `.mpk` du jeu.
- Incompatible avec Steins;Gate Elite, Steins;Gate 0, Linear Bounded Phenogram, My Darling's Embrace.
- Compatible avec le patch Committee of Zero s'il est déjà installé.

Traduction : projet [AlpaGit/sg-fr-patch](https://github.com/AlpaGit/sg-fr-patch) v1.0.1, contenu sous licence CC BY-NC-SA 4.0.
