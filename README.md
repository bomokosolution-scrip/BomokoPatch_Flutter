# Bomoko Patch (`com.bomoko.patch`)

Application Flutter qui génère des patchs smali (`patch.txt` + `.smali` dans un `.zip`) pour APK Editor :
**Login Dialog, Toast, Toast dégradé, Mise à jour, Annonce**.

## Compiler avec GitHub Actions
1. Créez un dépôt GitHub et poussez le contenu de ce dossier (branche `main`).
2. Onglet **Actions** > *Build APK* (se lance au push, ou *Run workflow*).
3. Téléchargez l'artefact **BomokoPatch-apk** : `BomokoPatch.apk`.

Le workflow exécute `flutter create --org com.bomoko --project-name bomoko_patch (puis remis en com.bomoko.patch)` pour produire les dossiers natifs
(applicationId `com.bomoko.patch`), copie l'icône (`android_overlay/` -> tous les `mipmap-*` + icône adaptative), puis `flutter build apk --release`.

## Utiliser un patch
Générez, enregistrez le `.zip` (ex. dans `WORKS/`), puis dans APK Editor : fichiers > menu **Patch** > choisir le zip > *Apply the patch*.

## Ajouter un modèle
1. Créez `assets/templates/mon_modele.smali.tpl` avec des champs `{{MON_CHAMP}}` (et `{{CLS}}` pour le nom de classe).
2. Ajoutez un `Template(...)` dans `lib/models.dart` : chaque champ `FieldDef('mon_champ', ...)` remplit `{{MON_CHAMP}}`.
   Types : texte, multiligne, nombre, couleur (converti en entier ARGB signé), interrupteur (0/1).

## Régénérer icône et animations
`python3 tool/make_assets.py` (Pillow requis).

> Les modèles smali ont été vérifiés par script (registres, labels, arguments) mais pas assemblés ici :
> testez chaque modèle sur une application de test avant diffusion. Ne patchez que des applications que vous avez le droit de modifier.
