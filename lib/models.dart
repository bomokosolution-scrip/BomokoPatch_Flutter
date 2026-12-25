import 'package:flutter/material.dart';
import 'theme.dart';

enum FieldType { text, multiline, number, color, toggle, choice }

enum PreviewKind { login, toast, dialog }

class FieldDef {
  final String key;
  final String label;
  final FieldType type;
  final dynamic def;
  final String? hint;
  final int? maxLength;
  final int min;
  final int max;
  final List<MapEntry<String, String>> choices;
  const FieldDef(
    this.key,
    this.label,
    this.type,
    this.def, {
    this.hint,
    this.maxLength,
    this.min = 0,
    this.max = 100000,
    this.choices = const [],
  });
}

/// Options partagées par les modèles de toast (correspondent aux captures
/// « Gradient Toast Maker » : direction du dégradé, position, durée).
const List<MapEntry<String, String>> kGradientDirections = [
  MapEntry('T-B', 'TOP_BOTTOM'),
  MapEntry('B-T', 'BOTTOM_TOP'),
  MapEntry('L-R', 'LEFT_RIGHT'),
  MapEntry('R-L', 'RIGHT_LEFT'),
];
const List<MapEntry<String, String>> kToastPositions = [
  MapEntry('Bas', '0x51'),
  MapEntry('Centre', '0x11'),
  MapEntry('Haut', '0x31'),
];
const List<MapEntry<String, String>> kToastDurations = [
  MapEntry('Long (3,5 s)', '3500'),
  MapEntry('Court (2 s)', '2000'),
];
const List<MapEntry<String, String>> kGraceOptions = [
  MapEntry('1 jour', '86400000'),
  MapEntry('3 jours', '259200000'),
  MapEntry('7 jours', '604800000'),
  MapEntry('30 jours', '2592000000'),
];

class Template {
  final String id;
  final String title;
  final String subtitle;
  final String asset;
  final String tag;
  final IconData icon;
  final PreviewKind kind;
  final List<int> accent;
  final List<FieldDef> fields;
  /// Modèles des classes internes additionnelles (ex. minuteur, travail réseau),
  /// dans l'ordre : la première devient "$1", la seconde "$2", etc.
  final List<String> extraAssets;
  const Template({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.asset,
    required this.tag,
    required this.icon,
    required this.kind,
    required this.accent,
    required this.fields,
    this.extraAssets = const [],
  });
}

const _cBg = FieldDef('c_bg', 'Fond de l\u2019écran', FieldType.color, Pal.bg);
const _cCard = FieldDef('c_card', 'Couleur de la carte', FieldType.color, Pal.card);
const _cA1 = FieldDef('c_acc1', 'Dégradé : couleur 1', FieldType.color, Pal.violet);
const _cA2 = FieldDef('c_acc2', 'Dégradé : couleur 2', FieldType.color, Pal.cyan);

const List<Template> kTemplates = [
  Template(
    id: 'login',
    title: 'Login Dialog',
    subtitle: 'Fenêtre de mot de passe au lancement',
    asset: 'login.smali.tpl',
    tag: 'Login',
    icon: Icons.lock_outline_rounded,
    kind: PreviewKind.login,
    accent: [Pal.violet, Pal.cyan],
    fields: [
      FieldDef('logo', 'Lettre du logo', FieldType.text, 'B', maxLength: 2),
      FieldDef('title', 'Titre', FieldType.text, 'Bomoko', maxLength: 40),
      FieldDef('subtitle', 'Sous-titre', FieldType.text, 'Accès Premium • connectez-vous pour continuer', maxLength: 90),
      FieldDef('hint', 'Texte du champ', FieldType.text, 'Mot de passe', maxLength: 30),
      FieldDef('button', 'Texte du bouton', FieldType.text, 'Se connecter', maxLength: 24),
      FieldDef('error', 'Message d\u2019erreur', FieldType.text, 'Mot de passe incorrect. Réessayez.', maxLength: 60),
      FieldDef('footer', 'Pied de carte', FieldType.text, 'Bomoko Premium', maxLength: 40),
      FieldDef('password', 'Mot de passe', FieldType.text, 'mysecretpassword123', maxLength: 40),
      _cBg,
      _cCard,
      _cA1,
      _cA2,
    ],
  ),
  Template(
    id: 'toast',
    title: 'Toast',
    subtitle: 'Message court, fond uni',
    asset: 'toast.smali.tpl',
    tag: 'Toast',
    icon: Icons.chat_bubble_outline_rounded,
    kind: PreviewKind.toast,
    accent: [0x3B82F6, 0x1E2347],
    fields: [
      FieldDef('message', 'Message', FieldType.text, 'Bienvenue sur Bomoko', maxLength: 90),
      FieldDef('direction', 'Direction du dégradé', FieldType.choice, 'TOP_BOTTOM', choices: kGradientDirections),
      FieldDef('position', 'Position', FieldType.choice, '0x51', choices: kToastPositions),
      FieldDef('duration', 'Durée', FieldType.choice, '3500', choices: kToastDurations),
      FieldDef('offset', 'Distance du bord (dp)', FieldType.number, 96, min: 0, max: 400),
      FieldDef('c_acc1', 'Couleur du fond', FieldType.color, 0x1E2347),
      FieldDef('c_acc2', 'Fond (2e couleur)', FieldType.color, 0x1E2347),
      FieldDef('c_text', 'Couleur du texte', FieldType.color, 0xFFFFFF),
    ],
  ),
  Template(
    id: 'toast_gradient',
    title: 'Toast dégradé',
    subtitle: 'Message animé avec dégradé',
    asset: 'toast.smali.tpl',
    tag: 'ToastDegrade',
    icon: Icons.auto_awesome_rounded,
    kind: PreviewKind.toast,
    accent: [Pal.violet, Pal.cyan],
    fields: [
      FieldDef('message', 'Message', FieldType.text, 'Patch appliqué avec succès', maxLength: 90),
      FieldDef('direction', 'Direction du dégradé', FieldType.choice, 'TOP_BOTTOM', choices: kGradientDirections),
      FieldDef('position', 'Position', FieldType.choice, '0x51', choices: kToastPositions),
      FieldDef('duration', 'Durée', FieldType.choice, '3500', choices: kToastDurations),
      FieldDef('offset', 'Distance du bord (dp)', FieldType.number, 96, min: 0, max: 400),
      _cA1,
      _cA2,
      FieldDef('c_text', 'Couleur du texte', FieldType.color, 0xFFFFFF),
    ],
  ),
  Template(
    id: 'update',
    title: 'Mise à jour',
    subtitle: 'Dialogue avec lien de téléchargement',
    asset: 'dialog.smali.tpl',
    tag: 'Update',
    icon: Icons.system_update_rounded,
    kind: PreviewKind.dialog,
    accent: [0x10B981, Pal.cyan],
    fields: [
      FieldDef('icon', 'Symbole', FieldType.text, '↑', maxLength: 2),
      FieldDef('title', 'Titre', FieldType.text, 'Mise à jour disponible', maxLength: 40),
      FieldDef('message', 'Message', FieldType.multiline, 'Une nouvelle version est prête. Mettez à jour pour profiter des dernières nouveautés.', maxLength: 220),
      FieldDef('button', 'Bouton principal', FieldType.text, 'Mettre à jour', maxLength: 24),
      FieldDef('later', 'Bouton secondaire (vide = aucun)', FieldType.text, 'Plus tard', maxLength: 24),
      FieldDef('link', 'Lien à ouvrir (vide = aucun)', FieldType.text, 'https://example.com', hint: 'https://…', maxLength: 200),
      FieldDef('force', 'Mise à jour obligatoire', FieldType.toggle, false),
      _cCard,
      _cA1,
      _cA2,
    ],
  ),
  Template(
    id: 'announce',
    title: 'Annonce',
    subtitle: 'Message de bienvenue ou d\u2019information',
    asset: 'dialog.smali.tpl',
    tag: 'Annonce',
    icon: Icons.campaign_rounded,
    kind: PreviewKind.dialog,
    accent: [0xF59E0B, 0xEC4899],
    fields: [
      FieldDef('icon', 'Symbole', FieldType.text, '★', maxLength: 2),
      FieldDef('title', 'Titre', FieldType.text, 'Bienvenue !', maxLength: 40),
      FieldDef('message', 'Message', FieldType.multiline, 'Merci d\u2019utiliser cette application. Découvrez toutes les fonctionnalités premium.', maxLength: 220),
      FieldDef('button', 'Bouton principal', FieldType.text, 'Compris', maxLength: 24),
      FieldDef('later', 'Bouton secondaire (vide = aucun)', FieldType.text, '', maxLength: 24),
      FieldDef('link', 'Lien à ouvrir (vide = aucun)', FieldType.text, '', hint: 'https://…', maxLength: 200),
      FieldDef('force', 'Impossible à fermer sans lien', FieldType.toggle, false),
      _cCard,
      FieldDef('c_acc1', 'Dégradé : couleur 1', FieldType.color, 0xF59E0B),
      FieldDef('c_acc2', 'Dégradé : couleur 2', FieldType.color, 0xEC4899),
    ],
  ),
  Template(
    id: 'login_online',
    title: 'Login en ligne',
    subtitle: 'Clé vérifiée par Firebase, un appareil par clé',
    asset: 'login_online.smali.tpl',
    extraAssets: ['login_online_worker.smali.tpl'],
    tag: 'LoginNet',
    icon: Icons.vpn_key_rounded,
    kind: PreviewKind.login,
    accent: [Pal.violet, Pal.cyan],
    fields: [
      FieldDef('firebase_url', 'URL de la base Firebase', FieldType.text, '',
          hint: 'https://votre-projet-default-rtdb.firebaseio.com', maxLength: 150),
      FieldDef('grace_ms', 'Délai hors-ligne', FieldType.choice, '604800000', choices: kGraceOptions),
      FieldDef('logo', 'Lettre du logo', FieldType.text, 'B', maxLength: 2),
      FieldDef('title', 'Titre', FieldType.text, 'Bomoko', maxLength: 40),
      FieldDef('subtitle', 'Sous-titre', FieldType.text, 'Entrez votre clé de licence', maxLength: 90),
      FieldDef('hint', 'Texte du champ', FieldType.text, 'Clé de licence', maxLength: 30),
      FieldDef('button', 'Texte du bouton', FieldType.text, 'Vérifier', maxLength: 24),
      FieldDef('error_empty', 'Erreur : champ vide', FieldType.text, 'Veuillez entrer une clé.', maxLength: 60),
      FieldDef('error_invalid', 'Erreur : clé invalide', FieldType.text, 'Clé invalide.', maxLength: 60),
      FieldDef('error_used', 'Erreur : déjà utilisée', FieldType.text, 'Cette clé est déjà utilisée sur un autre appareil.', maxLength: 80),
      FieldDef('error_network', 'Erreur : réseau', FieldType.text, 'Connexion impossible. Réessayez.', maxLength: 60),
      _cBg,
      _cCard,
      _cA1,
      _cA2,
    ],
  ),
  Template(
    id: 'toast_online',
    title: 'Toast en ligne',
    subtitle: 'Message piloté à distance (panel admin)',
    asset: 'toast_online.smali.tpl',
    extraAssets: ['toast_online_worker.smali.tpl', 'toast_online_dismiss.smali.tpl'],
    tag: 'ToastNet',
    icon: Icons.podcasts_rounded,
    kind: PreviewKind.toast,
    accent: [0x3B82F6, Pal.cyan],
    fields: [
      FieldDef('firebase_url', 'URL de la base Firebase', FieldType.text, '',
          hint: 'https://votre-projet-default-rtdb.firebaseio.com', maxLength: 150),
      FieldDef('direction', 'Direction du dégradé', FieldType.choice, 'TOP_BOTTOM', choices: kGradientDirections),
      FieldDef('position', 'Position', FieldType.choice, '0x51', choices: kToastPositions),
      FieldDef('duration', 'Durée', FieldType.choice, '3500', choices: kToastDurations),
      FieldDef('offset', 'Distance du bord (dp)', FieldType.number, 96, min: 0, max: 400),
      _cA1,
      _cA2,
      FieldDef('c_text', 'Couleur du texte', FieldType.color, 0xFFFFFF),
    ],
  ),
  Template(
    id: 'update_online',
    title: 'Mise à jour en ligne',
    subtitle: 'Message et lien pilotés à distance',
    asset: 'update_online.smali.tpl',
    extraAssets: ['update_online_worker.smali.tpl'],
    tag: 'UpdateNet',
    icon: Icons.cloud_sync_rounded,
    kind: PreviewKind.dialog,
    accent: [0x10B981, Pal.cyan],
    fields: [
      FieldDef('firebase_url', 'URL de la base Firebase', FieldType.text, '',
          hint: 'https://votre-projet-default-rtdb.firebaseio.com', maxLength: 150),
      FieldDef('icon', 'Symbole', FieldType.text, '↑', maxLength: 2),
      _cCard,
      _cA1,
      _cA2,
    ],
  ),
  Template(
    id: 'dialog_checkbox',
    title: 'Dialogue à case à cocher',
    subtitle: 'Avec « ne plus afficher »',
    asset: 'dialog_checkbox.smali.tpl',
    tag: 'DialogBox',
    icon: Icons.check_box_outlined,
    kind: PreviewKind.dialog,
    accent: [0x6366F1, Pal.cyan],
    fields: [
      FieldDef('icon', 'Symbole', FieldType.text, 'ℹ', maxLength: 2),
      FieldDef('title', 'Titre', FieldType.text, 'Information', maxLength: 40),
      FieldDef('message', 'Message', FieldType.multiline, 'Merci de lire attentivement ce message avant de continuer.', maxLength: 220),
      FieldDef('checkbox', 'Texte de la case à cocher', FieldType.text, 'Ne plus afficher ce message', maxLength: 60),
      FieldDef('button', 'Bouton principal', FieldType.text, 'OK', maxLength: 24),
      FieldDef('later', 'Bouton secondaire (vide = aucun)', FieldType.text, '', maxLength: 24),
      FieldDef('link', 'Lien à ouvrir (vide = aucun)', FieldType.text, '', hint: 'https://…', maxLength: 200),
      FieldDef('force', 'Impossible à fermer sans lien', FieldType.toggle, false),
      _cCard,
      FieldDef('c_acc1', 'Dégradé : couleur 1', FieldType.color, 0x6366F1),
      _cA2,
    ],
  ),
  Template(
    id: 'expiration',
    title: 'Dialogue d\u2019expiration',
    subtitle: 'Avec compte à rebours',
    asset: 'dialog_expiration.smali.tpl',
    extraAssets: ['dialog_expiration_inner.smali.tpl'],
    tag: 'Expire',
    icon: Icons.hourglass_bottom_rounded,
    kind: PreviewKind.dialog,
    accent: [0xFF6B81, 0xF59E0B],
    fields: [
      FieldDef('icon', 'Symbole', FieldType.text, '⏳', maxLength: 2),
      FieldDef('title', 'Titre', FieldType.text, 'Offre limitée', maxLength: 40),
      FieldDef('message', 'Message', FieldType.multiline, 'Cette offre expire bientôt. Profitez-en avant la fin du compte à rebours.', maxLength: 220),
      FieldDef('seconds', 'Durée du compte à rebours (s)', FieldType.number, 120, min: 5, max: 86400),
      FieldDef('expired', 'Texte une fois expiré', FieldType.text, 'Expiré', maxLength: 30),
      FieldDef('button', 'Bouton principal', FieldType.text, 'En profiter', maxLength: 24),
      FieldDef('later', 'Bouton secondaire (vide = aucun)', FieldType.text, '', maxLength: 24),
      FieldDef('link', 'Lien à ouvrir (vide = aucun)', FieldType.text, '', hint: 'https://…', maxLength: 200),
      FieldDef('force', 'Impossible à fermer sans lien', FieldType.toggle, false),
      _cCard,
      FieldDef('c_acc1', 'Dégradé : couleur 1', FieldType.color, 0xFF6B81),
      FieldDef('c_acc2', 'Dégradé : couleur 2', FieldType.color, 0xF59E0B),
    ],
  ),
];
