import 'package:flutter/material.dart';

import 'theme.dart';

/// Effet de pression doux sur n'importe quel widget.
class PressableScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  const PressableScale({super.key, required this.child, this.onTap});

  @override
  State<PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<PressableScale> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _down = true),
      onTapUp: (_) => setState(() => _down = false),
      onTapCancel: () => setState(() => _down = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool loading;
  final List<int> colors;
  const GradientButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.loading = false,
    this.colors = const [Pal.violet, Pal.cyan],
  });

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: loading ? null : onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 56,
        decoration: BoxDecoration(
          gradient: brandGradient(colors[0], colors[1]),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: col(colors[0], 0.38), blurRadius: 22, offset: const Offset(0, 8)),
          ],
        ),
        alignment: Alignment.center,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: loading
              ? const SizedBox(
                  key: ValueKey('l'),
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.6, color: Colors.white),
                )
              : Row(
                  key: const ValueKey('t'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, color: Colors.white, size: 22),
                      const SizedBox(width: 10),
                    ],
                    Text(label,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 16.5, fontWeight: FontWeight.w700, letterSpacing: 0.2)),
                  ],
                ),
        ),
      ),
    );
  }
}

class OutlineAction extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  const OutlineAction({super.key, required this.label, required this.icon, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: onPressed,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: col(Pal.card2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: col(Pal.stroke)),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20, color: col(Pal.sub)),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5)),
          ],
        ),
      ),
    );
  }
}

class IconBubble extends StatelessWidget {
  final IconData icon;
  final double size;
  final List<int> colors;
  const IconBubble({super.key, required this.icon, this.size = 54, this.colors = const [Pal.violet, Pal.cyan]});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: brandGradient(colors[0], colors[1]),
        borderRadius: BorderRadius.circular(size * 0.34),
        boxShadow: [BoxShadow(color: col(colors[0], 0.35), blurRadius: 16, offset: const Offset(0, 6))],
      ),
      child: Icon(icon, color: Colors.white, size: size * 0.5),
    );
  }
}

class GradientText extends StatelessWidget {
  final String text;
  final double size;
  const GradientText(this.text, {super.key, this.size = 30});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (r) => brandGradient().createShader(r),
      child: Text(text,
          style: TextStyle(fontSize: size, fontWeight: FontWeight.w800, letterSpacing: 0.4, color: Colors.white)),
    );
  }
}

/// Halos lumineux qui derivent lentement en arriere-plan.
class BackdropGlow extends StatefulWidget {
  const BackdropGlow({super.key});

  @override
  State<BackdropGlow> createState() => _BackdropGlowState();
}

class _BackdropGlowState extends State<BackdropGlow> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(seconds: 9))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _orb(int rgb, double size, Alignment a) {
    return Align(
      alignment: a,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [col(rgb, 0.30), col(rgb, 0.0)]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = Curves.easeInOut.transform(_c.value);
          return Stack(
            children: [
              _orb(Pal.violet, 380, Alignment(-1.1 + 0.4 * t, -0.9 + 0.2 * t)),
              _orb(Pal.cyan, 340, Alignment(1.2 - 0.4 * t, -0.2 + 0.3 * t)),
              _orb(Pal.violet, 300, Alignment(0.2 + 0.3 * t, 1.2 - 0.3 * t)),
            ],
          );
        },
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 10),
      child: Text(text.toUpperCase(),
          style: TextStyle(
              color: col(Pal.sub), fontSize: 12.5, fontWeight: FontWeight.w700, letterSpacing: 1.4)),
    );
  }
}

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  const GlassCard({super.key, required this.child, this.padding = const EdgeInsets.all(18)});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: col(Pal.card, 0.92),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: col(Pal.stroke)),
      ),
      child: child,
    );
  }
}

const List<int> kSwatches = [
  0x8B5CF6, 0x06B6D4, 0x3B82F6, 0x10B981, 0xF59E0B, 0xEF4444,
  0xEC4899, 0xF97316, 0x1E2347, 0x11152B, 0x070A14, 0xFFFFFF,
];

String hex6(int rgb) => (rgb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase();

class ColorField extends StatelessWidget {
  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  const ColorField({super.key, required this.label, required this.value, required this.onChanged});

  Future<void> _custom(BuildContext context) async {
    final ctrl = TextEditingController(text: hex6(value));
    final res = await showDialog<int>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Couleur personnalisée'),
          content: TextField(
            controller: ctrl,
            autofocus: true,
            maxLength: 6,
            textCapitalization: TextCapitalization.characters,
            decoration: const InputDecoration(prefixText: '#  ', hintText: 'RRGGBB'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
            TextButton(
              onPressed: () {
                final v = ctrl.text.trim().replaceAll('#', '');
                final n = v.length == 6 ? int.tryParse(v, radix: 16) : null;
                Navigator.pop(ctx, n);
              },
              child: const Text('Appliquer'),
            ),
          ],
        );
      },
    );
    if (res != null) onChanged(res);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label, style: TextStyle(color: col(Pal.sub), fontSize: 14))),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                    color: col(value), shape: BoxShape.circle, border: Border.all(color: Colors.white24)),
              ),
              const SizedBox(width: 8),
              Text('#${hex6(value)}',
                  style: TextStyle(color: col(Pal.muted), fontSize: 12.5)),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kSwatches.length + 1,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, i) {
                if (i == kSwatches.length) {
                  return PressableScale(
                    onTap: () => _custom(context),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: col(Pal.card2),
                        border: Border.all(color: col(Pal.stroke), width: 1.4),
                      ),
                      child: Icon(Icons.colorize_rounded, size: 19, color: col(Pal.sub)),
                    ),
                  );
                }
                final c = kSwatches[i];
                final sel = (value & 0xFFFFFF) == c;
                return PressableScale(
                  onTap: () => onChanged(c),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutBack,
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: col(c),
                      shape: BoxShape.circle,
                      border: Border.all(color: sel ? Colors.white : col(Pal.stroke), width: sel ? 2.6 : 1.2),
                      boxShadow: sel ? [BoxShadow(color: col(c, 0.55), blurRadius: 12)] : const [],
                    ),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 180),
                      opacity: sel ? 1 : 0,
                      child: Icon(Icons.check_rounded,
                          size: 20, color: c == 0xFFFFFF ? Colors.black : Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
