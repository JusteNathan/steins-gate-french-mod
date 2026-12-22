STEINS;GATE - TRADUCTION FRANCAISE
==================================

Traduction francaise de STEINS;GATE (Steam, app id 412830) : scenario complet
(Prologue + chapitres 1 a 11), TIPS, interface, SMS, pieces jointes, avec une
police etendue pour afficher les accents francais.

Basee sur la traduction francaise non officielle du projet AlpaGit/sg-fr-patch
(v1.0.1) : https://github.com/AlpaGit/sg-fr-patch
La traduction est distribuee sous licence CC BY-NC-SA 4.0, voir CREDITS.md.


CE QUI EST TRADUIT
------------------
- Scenario principal (Prologue + chapitres 1 a 11) : 100 %.
- TIPS (encyclopedie du jeu) : 100 %.
- Interface, menus, ecrans systeme, messages : 100 %.
- Pieces jointes (documents, photos, memos) : 100 %.
- SMS : 100 %.
- Titres de chapitres, tutoriel, noms de personnages secondaires, credits :
  traduits.
Les noms propres (Okabe, Kurisu...), adresses e-mail, titres de morceaux et
interjections ("Hmm...", "Heh...") restent tels quels.

Traduits aussi dans les images :
- Ecran titre : boutons JOUER / CHARGER / EXTRA / CONFIG / AIDE, texte sous
  le logo, "Appuyez sur Entree", "Changer d'utilisateur actif".
- Boutons de menu rapide : CHARGER, CHARG. RAPIDE, LISTE DES FINS, GALERIE CG,
  GALERIE SON, GALERIE VIDEO, SAUVEGARDE.

Non traduits (autres textes incrustes dans les images) :
- Ecran CONFIG, chargement/sauvegarde, galeries, menu en jeu, telephone.
- Images de fond contenant du texte (panneaux, journaux, ecrans d'ordi).
- Sous-titres des cinematiques (OP / ED).

Langue : c'est une traduction depuis l'anglais officiel (JAST/Nitroplus), pas
depuis le japonais.

Non compatible avec Steins;Gate Elite, Steins;Gate 0, Linear Bounded Phenogram
ou My Darling's Embrace.


FICHIERS MODIFIES
-----------------
Dans STEINS;GATE/USRDIR/ :

  script.mpk   textes du jeu (scenario, TIPS, SMS, interface)
  system.mpk   textures systeme, dont les polices avec les accents francais

L'installateur sauvegarde les deux originaux en script.mpk.orig-FR et
system.mpk.orig-FR avant remplacement. La desinstallation les restaure a
l'identique.

Aucune sauvegarde du jeu n'est modifiee : elles restent compatibles.


COMMENT ACTIVER LE FRANCAIS
---------------------------
Rien a regler dans le jeu : les textes sont directement remplaces par leur
version francaise. Lancez le jeu par Steam, le texte est en francais.


INSTALLATION - WINDOWS
----------------------
1. Decompressez l'archive du mod dans un dossier, par exemple Documents\SG-FR.
2. Fermez STEINS;GATE s'il est ouvert.
3. Double-cliquez sur Traduction-Francaise.bat.
4. Tapez 1 puis Entree pour installer.
5. Lancez le jeu par Steam.

Le script detecte tout seul le dossier du jeu via Steam. Si le jeu est sur un
autre disque et n'est pas trouve :

  Traduction-Francaise.bat install --path "D:\SteamLibrary\steamapps\common\STEINS;GATE"

Installation manuelle (si le script echoue) :
1. Dans Steam : clic droit sur STEINS;GATE > Gerer > Parcourir les fichiers locaux.
2. Ouvrez le dossier USRDIR.
3. Renommez script.mpk en script.mpk.orig-FR (sauvegarde).
4. Renommez system.mpk en system.mpk.orig-FR (sauvegarde).
5. Copiez les fichiers script.mpk et system.mpk du dossier mod dans USRDIR.
6. Lancez le jeu.


INSTALLATION - LINUX / STEAM DECK
---------------------------------
1. Decompressez l'archive du mod.
2. Ouvrez un terminal dans ce dossier.
3. Fermez le jeu, puis lancez :

  bash Traduction-Francaise.sh

4. Tapez 1 puis Entree pour installer.
5. Lancez le jeu.

Sans menu :

  bash Traduction-Francaise.sh install
  bash Traduction-Francaise.sh uninstall
  bash Traduction-Francaise.sh status

Chemin manuel si besoin :

  bash Traduction-Francaise.sh install --path "/chemin/.../steamapps/common/STEINS;GATE"


DESINSTALLER
------------
Relancez le script et choisissez 2 (Desinstaller). Les originaux sont restaures
depuis USRDIR/script.mpk.orig-FR et USRDIR/system.mpk.orig-FR, puis les copies
de sauvegarde sont supprimees.

Si les sauvegardes d'origine ont ete perdues : Steam > STEINS;GATE > Proprietes >
Fichiers installes > Verifier l'integrite des fichiers du jeu.


VERIFIER L'INSTALLATION
-----------------------
Choisissez 3 (Etat). Le script affiche pour chaque fichier :
- "installe (identique au mod)" : tout va bien.
- "original (mod non installe)" : le fichier d'origine est en place.
- "different du mod (original, ou jeu mis a jour)" : une mise a jour Steam a
  change le jeu ; le mod doit etre reconstruit.

Il affiche aussi la presence des sauvegardes d'origine.

Tailles attendues (v1.0.1) :
  script.mpk FR   6 830 096 octets (~6,5 Mo)
  system.mpk FR 133 601 432 octets (~127 Mo)


PROBLEMES FREQUENTS
-------------------
Les textes sont toujours en anglais
- Fermez le jeu et verifiez l'etat avec le script (choix 3), ou la taille de
  USRDIR/script.mpk (6 830 096 octets pour la version francaise).

"Le jeu est lance"
- Fermez completement STEINS;GATE et relancez le script.

"Jeu introuvable automatiquement"
- Passez le dossier STEINS;GATE avec --path "chemin complet".

Apres une mise a jour Steam
- Verifiez l'etat (choix 3). Si un fichier est "different du mod", desinstallez
  puis reinstallez ; si le jeu a vraiment change, le mod doit etre refait.
- La verification d'integrite des fichiers dans Steam remet aussi le jeu en
  anglais.

Accents mal alignes dans les TIPS ou les SMS
- Limite connue de la police etendue : leger decalage vertical possible sur
  certains caracteres ajoutes. Le texte reste lisible.


BON A SAVOIR
------------
- Aucun fichier d'origine n'est perdu : il est copie en .orig-FR avant
  remplacement.
- Le mod ne change que les textes et la police : ni le son, ni les controles,
  ni la progression.
- Le dossier mod peut etre copie tel quel de Windows vers Linux et inversement.
- Compatible avec le patch Committee of Zero s'il est deja installe.
