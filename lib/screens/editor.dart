import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../generator.dart';
import '../models.dart';
import '../preview.dart';
import '../theme.dart';
import '../widgets.dart';
import 'result_sheet.dart';

class EditorScreen extends StatefulWidget {
  final Template t;
  const EditorScreen({super.key, required this.t});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  late final Map<String, dynamic> values;
  final Map<String, TextEditingController> ctrls = {};
  final TextEditingController authorCtrl = TextEditingController(text: 'Bomoko');
  final TextEditingController pkgCtrl = TextEditingController(text: '*');
  bool busy = false;

  @override
  void initState() {
    super.initState();
    values = {for (final f in widget.t.fields) f.key: f.def};
    for (final f in widget.t.fields) {
      if (f.type == FieldType.text || f.type == FieldType.multiline || f.type == FieldType.number) {
        ctrls[f.key] = TextEditingController(text: f.def.toString());
      }
    }
  }

  @override
  void dispose() {
    for (final c in ctrls.values) {
      c.dispose();
    }
    authorCtrl.dispose();
    pkgCtrl.dispose();
    super.dispose();
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<PatchResult?> _make() async {
    final err = PatchGenerator.validate(widget.t, values);
    if (err != null) {
      _toast(err);
      return null;
    }
    try {
      final tpl = await rootBundle.loadString('assets/templates/${widget.t.asset}');
      final extraTpls = [
        for (final a in widget.t.extraAssets) await rootBundle.loadString('assets/templates/$a'),
      ];
      return PatchGenerator.build(widget.t, values, tpl,
          author: authorCtrl.text, package: pkgCtrl.text, extraTpls: extraTpls);
    } catch (e) {
      _toast('Erreur de génération : $e');
      return null;
    }
  }

  Future<void> _generate() async {
    if (busy) return;
    FocusScope.of(context).unfocus();
    setState(() => busy = true);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    final res = await _make();
    if (!mounted) return;
    setState(() => busy = false);
    if (res == null) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ResultSheet(result: res),
    );
  }

  Future<void> _showCode() async {
    final res = await _make();
    if (res == null || !mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CodeSheet(result: res),
    );
  }

  Widget _field(FieldDef f) {
    switch (f.type) {
      case FieldType.color:
        return ColorField(
          label: f.label,
          value: values[f.key] as int,
          onChanged: (c) => setState(() => values[f.key] = c),
        );
      case FieldType.toggle:
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Container(
            decoration: BoxDecoration(
              color: col(Pal.card2),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: col(Pal.stroke)),
            ),
            child: SwitchListTile(
              title: Text(f.label, style: const TextStyle(fontSize: 14.5)),
              value: values[f.key] as bool,
              activeColor: col(Pal.cyan),
              onChanged: (b) => setState(() => values[f.key] = b),
            ),
          ),
        );
      case FieldType.choice:
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(f.label, style: TextStyle(color: col(Pal.sub), fontSize: 13)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final c in f.choices)
                    PressableScale(
                      onTap: () => setState(() => values[f.key] = c.value),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                        decoration: BoxDecoration(
                          color: values[f.key] == c.value ? col(Pal.violet, 0.25) : col(Pal.card2),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                              color: values[f.key] == c.value ? col(Pal.violet) : col(Pal.stroke),
                              width: values[f.key] == c.value ? 1.6 : 1),
                        ),
                        child: Text(c.key,
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: values[f.key] == c.value ? Colors.white : col(Pal.sub))),
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      case FieldType.number:
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: TextField(
            controller: ctrls[f.key],
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(labelText: f.label, helperText: '${f.min} – ${f.max}'),
            onChanged: (s) => setState(() => values[f.key] = int.tryParse(s) ?? f.def),
          ),
        );
      case FieldType.text:
      case FieldType.multiline:
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: TextField(
            controller: ctrls[f.key],
            maxLength: f.maxLength,
            minLines: f.type == FieldType.multiline ? 3 : 1,
            maxLines: f.type == FieldType.multiline ? 5 : 1,
            decoration: InputDecoration(labelText: f.label, hintText: f.hint),
            onChanged: (s) => setState(() => values[f.key] = s),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.t;
    final textFields = t.fields.where((f) => f.type != FieldType.color).toList();
    final colorFields = t.fields.where((f) => f.type == FieldType.color).toList();
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: BackdropGlow()),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 4, 20, 0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                      Hero(tag: 'ic-${t.id}', child: IconBubble(icon: t.icon, size: 40, colors: t.accent)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(t.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 30),
                    children: [
                      const SectionTitle('Aperçu'),
                      PatchPreview(t: t, v: values),
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text('Aperçu approximatif : le rendu final suit les réglages Android.',
                            textAlign: TextAlign.center, style: TextStyle(fontSize: 11.5, color: col(Pal.muted))),
                      ),
                      const SectionTitle('Contenu'),
                      for (final f in textFields) _field(f),
                      if (colorFields.isNotEmpty) const SectionTitle('Couleurs'),
                      GlassCard(
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                        child: Column(children: [for (final f in colorFields) _field(f)]),
                      ),
                      const SectionTitle('Options du patch'),
                      TextField(
                        controller: pkgCtrl,
                        decoration: const InputDecoration(
                            labelText: 'Package cible', helperText: '* = toutes les applications'),
                      ),
                      const SizedBox(height: 14),
                      TextField(controller: authorCtrl, decoration: const InputDecoration(labelText: 'Auteur')),
                      const SizedBox(height: 26),
                      GradientButton(
                        label: 'Générer le patch',
                        icon: Icons.auto_fix_high_rounded,
                        loading: busy,
                        colors: t.accent.length == 2 && t.id != 'toast' ? t.accent : const [Pal.violet, Pal.cyan],
                        onPressed: _generate,
                      ),
                      const SizedBox(height: 12),
                      OutlineAction(label: 'Voir le code', icon: Icons.code_rounded, onPressed: _showCode),
                    ],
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
