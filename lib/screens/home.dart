import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../models.dart';
import '../theme.dart';
import '../widgets.dart';
import 'admin.dart';
import 'editor.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _open(BuildContext context, Template t) {
    Navigator.of(context).push(PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 450),
      reverseTransitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (_, __, ___) => EditorScreen(t: t),
      transitionsBuilder: (_, anim, __, child) {
        final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero).animate(curved),
            child: child,
          ),
        );
      },
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: BackdropGlow()),
          SafeArea(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                _Header(),
                const SectionTitle('Modèles de patchs'),
                for (var i = 0; i < kTemplates.length; i++)
                  _Appear(
                    index: i,
                    child: _TemplateCard(t: kTemplates[i], onTap: () => _open(context, kTemplates[i])),
                  ),
                _Appear(
                  index: kTemplates.length,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: PressableScale(
                      onTap: () => Navigator.of(context)
                          .push(MaterialPageRoute<void>(builder: (_) => const AdminScreen())),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: col(Pal.card2, 0.7),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: col(Pal.stroke)),
                        ),
                        child: Row(children: [
                          Icon(Icons.admin_panel_settings_outlined, color: col(Pal.cyan)),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Panel admin',
                                    style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700)),
                                Text('Licences, messages, mises à jour, GitHub',
                                    style: TextStyle(fontSize: 12.5, color: col(Pal.sub))),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios_rounded, size: 15, color: col(Pal.muted)),
                        ]),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                _Appear(
                  index: kTemplates.length + 1,
                  child: Center(
                    child: Text('Fichiers .zip prêts pour APK Editor',
                        style: TextStyle(color: col(Pal.muted), fontSize: 12.5)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 190,
          child: Lottie.asset(
            'assets/lottie/hero.json',
            fit: BoxFit.contain,
            repeat: true,
            errorBuilder: (c, e, s) => Image.asset('assets/images/icon.png', height: 110),
          ),
        ),
        const GradientText('Bomoko Patch', size: 32),
        const SizedBox(height: 6),
        Text('Créez des patchs smali en quelques secondes',
            textAlign: TextAlign.center, style: TextStyle(color: col(Pal.sub), fontSize: 14.5)),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            _chip(Icons.bolt_rounded, '${kTemplates.length} modèles'),
            _chip(Icons.palette_outlined, 'Couleurs libres'),
            _chip(Icons.preview_rounded, 'Aperçu direct'),
          ],
        ),
      ],
    );
  }

  Widget _chip(IconData i, String s) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: col(Pal.card2, 0.8),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: col(Pal.stroke)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(i, size: 15, color: col(Pal.cyan)),
        const SizedBox(width: 6),
        Text(s, style: TextStyle(fontSize: 12.5, color: col(Pal.sub), fontWeight: FontWeight.w600)),
      ]),
    );
  }
}

/// Apparition progressive (fondu + glissement) avec delai par index.
class _Appear extends StatelessWidget {
  final int index;
  final Widget child;
  const _Appear({required this.index, required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 450 + index * 90),
      curve: Curves.easeOutCubic,
      builder: (context, v, c) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, (1 - v) * 28), child: c),
      ),
      child: child,
    );
  }
}

class _TemplateCard extends StatelessWidget {
  final Template t;
  final VoidCallback onTap;
  const _TemplateCard({required this.t, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: PressableScale(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: col(Pal.card, 0.92),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: col(Pal.stroke)),
          ),
          child: Row(
            children: [
              Hero(tag: 'ic-${t.id}', child: IconBubble(icon: t.icon, colors: t.accent)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 3),
                    Text(t.subtitle, style: TextStyle(fontSize: 13, color: col(Pal.sub))),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, size: 16, color: col(Pal.muted)),
            ],
          ),
        ),
      ),
    );
  }
}
