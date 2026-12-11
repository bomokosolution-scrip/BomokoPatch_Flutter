import 'package:flutter/material.dart';
import 'theme.dart';

enum FieldType { text, multiline, number, color, toggle }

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
  const FieldDef(
    this.key,
    this.label,
    this.type,
    this.def, {
    this.hint,
    this.maxLength,
    this.min = 0,
    this.max = 100000,
  });
}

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
      FieldDef('duration', 'Durée (ms)', FieldType.number, 3000, min: 500, max: 60000),
      FieldDef('offset', 'Distance du bas (dp)', FieldType.number, 96, min: 0, max: 400),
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
      FieldDef('duration', 'Durée (ms)', FieldType.number, 3500, min: 500, max: 60000),
      FieldDef('offset', 'Distance du bas (dp)', FieldType.number, 96, min: 0, max: 400),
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
];
