import 'package:flutter/material.dart';

import 'models.dart';
import 'theme.dart';

/// Apercu approximatif (Flutter) du rendu Android reel.
class PatchPreview extends StatelessWidget {
  final Template t;
  final Map<String, dynamic> v;
  const PatchPreview({super.key, required this.t, required this.v});

  String _s(String k) => (v[k] ?? '').toString();
  int _c(String k) => (v[k] is int) ? v[k] as int : 0;

  static const Duration _d = Duration(milliseconds: 260);

  @override
  Widget build(BuildContext context) {
    switch (t.kind) {
      case PreviewKind.login:
        return _login();
      case PreviewKind.toast:
        return _toast();
      case PreviewKind.dialog:
        return _dialog();
    }
  }

  Widget _frame({required Widget child, int bg = 0x0B1024, double height = 340}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: AnimatedContainer(
        duration: _d,
        height: height,
        width: double.infinity,
        color: col(bg),
        child: child,
      ),
    );
  }

  Widget _logo(String text, {double size = 56}) {
    return AnimatedContainer(
      duration: _d,
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, gradient: brandGradient(_c('c_acc1'), _c('c_acc2'))),
      child: Text(text,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: size * 0.44)),
    );
  }

  Widget _gradBtn(String label, {double h = 44}) {
    return AnimatedContainer(
      duration: _d,
      height: h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: brandGradient(_c('c_acc1'), _c('c_acc2')),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
    );
  }

  Widget _login() {
    return _frame(
      bg: _c('c_bg'),
      child: Center(
        child: AnimatedContainer(
          duration: _d,
          width: 262,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: col(_c('c_card')),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: col(Pal.stroke)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _logo(_s('logo')),
              const SizedBox(height: 12),
              Text(_s('title'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
              const SizedBox(height: 4),
              Text(_s('subtitle'),
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: col(Pal.sub))),
              const SizedBox(height: 16),
              Container(
                height: 44,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: col(Pal.card2),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: col(0x2E3566)),
                ),
                child: Text(_s('hint'), style: TextStyle(color: col(Pal.muted), fontSize: 14)),
              ),
              const SizedBox(height: 14),
              _gradBtn(_s('button')),
              const SizedBox(height: 12),
              Text(_s('footer'), style: TextStyle(fontSize: 10.5, color: col(0x5A6290))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fakeApp() {
    Widget bar(double w, double h) => Container(
          width: w,
          height: h,
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(color: col(0xFFFFFF, 0.07), borderRadius: BorderRadius.circular(8)),
        );
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        bar(120, 18),
        bar(220, 12),
        bar(180, 12),
        const SizedBox(height: 10),
        bar(double.infinity, 70),
        bar(double.infinity, 70),
      ]),
    );
  }

  Widget _toast() {
    return _frame(
      height: 230,
      child: Stack(children: [
        _fakeApp(),
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 26, left: 16, right: 16),
            child: AnimatedContainer(
              duration: _d,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [col(_c('c_acc1')), col(_c('c_acc2'))]),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withAlpha(90), blurRadius: 14, offset: const Offset(0, 6))],
              ),
              child: Text(_s('message'),
                  textAlign: TextAlign.center,
                  style: TextStyle(color: col(_c('c_text')), fontWeight: FontWeight.w700, fontSize: 14)),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _dialog() {
    final later = _s('later');
    return _frame(
      height: 400,
      child: Stack(children: [
        _fakeApp(),
        Positioned.fill(child: Container(color: Colors.black.withAlpha(150))),
        Center(
          child: AnimatedContainer(
            duration: _d,
            width: 262,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: col(_c('c_card')),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: col(Pal.stroke)),
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              _logo(_s('icon'), size: 54),
              const SizedBox(height: 14),
              Text(_s('title'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: Colors.white)),
              const SizedBox(height: 8),
              Text(_s('message'),
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 13.5, color: col(Pal.sub), height: 1.35)),
              const SizedBox(height: 18),
              _gradBtn(_s('button'), h: 46),
              if (later.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(later, style: TextStyle(color: col(Pal.sub), fontSize: 13.5)),
              ],
            ]),
          ),
        ),
      ]),
    );
  }
}
