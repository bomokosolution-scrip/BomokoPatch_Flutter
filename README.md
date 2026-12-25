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

## Login en ligne (clé + un appareil par clé)

Ce modèle vérifie la clé auprès d'une base **Firebase Realtime Database** à chaque lancement
(avec un délai hors-ligne configurable), et empêche qu'une même clé serve sur deux appareils.

1. Dans la [console Firebase](https://console.firebase.google.com), créez un projet, puis
   **Build > Realtime Database > Créer une base de données**. Notez son URL
   (`https://VOTRE-PROJET-default-rtdb.firebaseio.com` ou `…-default-rtdb.REGION.firebasedatabase.app`).
2. Onglet **Règles** de la base : collez le contenu de `firebase/database.rules.json` (dans ce
   dépôt) et publiez.
3. Pour créer une licence, ajoutez dans la base, sous `licenses/VOTRE_CLE` :
   `{ "active": true }` (le `deviceId` se remplit tout seul au premier lancement patché).
   Pour révoquer une clé : passez `active` à `false`, ou effacez `deviceId` pour la libérer
   sur un nouvel appareil.
4. Dans l'application Bomoko Patch, modèle **Login en ligne**, collez cette URL dans
   « URL de la base Firebase ».

> La clé API n'est jamais stockée dans le patch : les règles ci-dessus limitent déjà ce qu'un
> appareil peut lire ou écrire. Une licence ne peut être créée ou activée que depuis la
> console Firebase (ou un panel admin authentifié, à venir).

## Panel admin (dans l'application)

Carte « Panel admin » sur l'écran d'accueil. Au premier lancement, réglages :

1. **URL de la base** et **clé Web API** (console Firebase > ⚙️ Paramètres du projet > Général >
   vos applications > config > `apiKey`).
2. Console Firebase > **Authentication** > méthode **E-mail/mot de passe** > activer, puis créez
   un compte admin (onglet Users > Add user). C'est l'e-mail/mot de passe à saisir dans
   l'application.
3. Dépôt et jeton GitHub (optionnel, pour l'onglet GitHub) : créez un jeton à
   [réglages fins](https://github.com/settings/personal-access-tokens) avec les droits
   **Variables : Read and write** et **Actions : Read and write**, limité à ce dépôt.

Tout est gardé dans le trousseau sécurisé du téléphone (Keystore/Keychain), jamais ailleurs.

- **Licences** : créer une clé (générée au hasard), l'activer/désactiver, libérer l'appareil
  qui lui est associé, ou la supprimer.
- **Messages** : publier un toast (lu par le modèle « Toast en ligne ») ou une mise à jour
  (titre, message, bouton, lien, obligatoire ou non — lue par « Mise à jour en ligne »).
  Chaque publication a un numéro de version : un appareil qui l'a déjà vue ne la revoit pas,
  sauf si elle est marquée obligatoire.
- **GitHub** : mettre à jour la variable `CONFIG_URL` ou relancer le build, sans ouvrir GitHub.

## Variable GitHub `CONFIG_URL` (mises à jour, toasts à distance)

Pour piloter un message ou une mise à jour depuis GitHub sans repasser par l'application,
l'API GitHub permet de créer/modifier une variable de dépôt par un simple appel :

```
PATCH https://api.github.com/repos/<owner>/<repo>/actions/variables/CONFIG_URL
Authorization: Bearer <jeton avec droits "Variables">
Content-Type: application/json

{"name":"CONFIG_URL","value":"https://VOTRE-URL"}
```
(`POST .../actions/variables` si la variable n'existe pas encore). Cette partie (jeton stocké
de façon sûre sur l'appareil, et bouton pour relancer le workflow) n'est pas encore dans cette
version de l'application : dites-moi quand vous voulez que je l'ajoute.

## Régénérer icône et animations
`python3 tool/make_assets.py` (Pillow requis).

> Les modèles smali ont été vérifiés par script (registres, labels, arguments) mais pas assemblés ici :
> testez chaque modèle sur une application de test avant diffusion. Ne patchez que des applications que vous avez le droit de modifier.
