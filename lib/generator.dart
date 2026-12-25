import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:archive/archive.dart';

import 'models.dart';

class PatchResult {
  final String cls;
  final String zipName;
  final String patchTxt;
  final String smali;
  /// Classes internes additionnelles (ex. minuteur, travail réseau), dans l'ordre
  /// "$1", "$2"… Chaque entrée est {nom de fichier: contenu}.
  final List<MapEntry<String, String>> extraSmali;
  final Uint8List zip;
  const PatchResult(this.cls, this.zipName, this.patchTxt, this.smali, this.zip,
      {this.extraSmali = const []});
}

class PatchGenerator {
  /// Echappe une chaine pour un litteral smali (`const-string` / `.field`).
  static String escape(String s) {
    final b = StringBuffer();
    for (final c in s.codeUnits) {
      if (c == 0x22) {
        b.write('\\"');
      } else if (c == 0x5c) {
        b.write('\\\\');
      } else if (c == 10) {
        b.write('\\n');
      } else if (c == 13) {
        b.write('\\r');
      } else if (c == 9) {
        b.write('\\t');
      } else if (c < 0x20 || c > 0x7e) {
        b.write('\\u${c.toRadixString(16).padLeft(4, '0')}');
      } else {
        b.writeCharCode(c);
      }
    }
    return b.toString();
  }

  /// 0xRRGGBB -> entier ARGB signe (opaque), tel qu'attendu par `const`.
  static String signedColor(int rgb) {
    final v = 0xFF000000 | (rgb & 0xFFFFFF);
    return (v >= 0x80000000 ? v - 0x100000000 : v).toString();
  }

  static String? validate(Template t, Map<String, dynamic> v) {
    if (t.id == 'login') {
      final pw = (v['password'] ?? '').toString();
      if (pw.isEmpty) return 'Le mot de passe ne peut pas être vide.';
    }
    if (t.fields.any((f) => f.key == 'firebase_url')) {
      final url = (v['firebase_url'] ?? '').toString().trim();
      if (!url.startsWith('https://') || !url.contains('.')) {
        return 'Indiquez l\u2019URL de votre base Firebase (https://…firebaseio.com ou …firebasedatabase.app).';
      }
      if (url.endsWith('/')) {
        return 'L\u2019URL ne doit pas se terminer par un « / ».';
      }
    }
    final link = (v['link'] ?? '').toString().trim();
    if (link.isNotEmpty && !link.contains('://')) {
      return 'Le lien doit commencer par https://';
    }
    if (t.kind == PreviewKind.toast && (v['message'] ?? '').toString().trim().isEmpty) {
      return 'Le message ne peut pas être vide.';
    }
    return null;
  }

  static String _suffix() {
    final r = Random.secure();
    return List.generate(3, (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
  }

  static const String _patchHead = r'''# Bomoko Patch - @ID@
# Genere par Bomoko Patch

[MIN_ENGINE_VER]
1
[AUTHOR]
@AUTHOR@
[PACKAGE]
@PACKAGE@
''';

  static const String _patchTail = r'''[MATCH_REPLACE]
TARGET:
    [LAUNCHER_ACTIVITIES]
MATCH:
\.method (.+) onCreate\(Landroid/os/Bundle;\)V\n    \.(registers|locals) (\d+)
REGEX:
    true
REPLACE:
.method ${GROUP1} onCreate(Landroid/os/Bundle;)V
    .${GROUP2} ${GROUP3}

    invoke-static {p0}, Lbomoko/gen/@CLS@;->show(Landroid/content/Context;)V

[/MATCH_REPLACE]
''';

  static String _fill(String tpl, String cls, Template t, Map<String, dynamic> values) {
    final known = {'CLS', ...t.fields.map((f) => f.key.toUpperCase())};
    for (final m in RegExp(r'\{\{([A-Z0-9_]+)\}\}').allMatches(tpl)) {
      if (!known.contains(m.group(1))) {
        throw StateError('Champ de modèle inconnu : ${m.group(1)}');
      }
    }
    var out = tpl.replaceAll('{{CLS}}', cls);
    for (final f in t.fields) {
      final raw = values[f.key] ?? f.def;
      String rep;
      switch (f.type) {
        case FieldType.color:
          rep = signedColor(raw as int);
          break;
        case FieldType.number:
          rep = (raw as int).clamp(f.min, f.max).toString();
          break;
        case FieldType.toggle:
          rep = (raw as bool) ? '1' : '0';
          break;
        case FieldType.choice:
          rep = raw.toString();
          break;
        default:
          rep = escape(raw.toString());
      }
      out = out.replaceAll('{{${f.key.toUpperCase()}}}', rep);
    }
    return out;
  }

  static PatchResult build(
    Template t,
    Map<String, dynamic> values,
    String smaliTpl, {
    String author = 'Bomoko',
    String package = '*',
    List<String> extraTpls = const [],
  }) {
    final cls = 'B${t.tag}${_suffix()}';
    final out = _fill(smaliTpl, cls, t, values);
    final extras = <MapEntry<String, String>>[
      for (var i = 0; i < extraTpls.length; i++)
        MapEntry('$cls\$${i + 1}.smali', _fill(extraTpls[i], cls, t, values)),
    ];

    final pkg = package.trim().isEmpty ? '*' : package.trim();
    final auth = author.trim().isEmpty ? 'Bomoko' : author.trim();
    final fileNames = ['$cls.smali', ...extras.map((e) => e.key)];
    final addFiles = StringBuffer('[ADD_FILES]\nSOURCE:\n');
    for (final f in fileNames) {
      addFiles.writeln('    $f');
    }
    addFiles.writeln('TARGET:');
    for (final f in fileNames) {
      addFiles.writeln('    smali/$f');
    }
    addFiles.writeln('[/ADD_FILES]');
    final patch = _patchHead
            .replaceAll('@ID@', t.id)
            .replaceAll('@AUTHOR@', auth.replaceAll('\n', ' '))
            .replaceAll('@PACKAGE@', pkg.replaceAll('\n', ' ')) +
        addFiles.toString() +
        _patchTail.replaceAll('@CLS@', cls);

    final pBytes = utf8.encode(patch);
    final sBytes = utf8.encode(out);
    final archive = Archive()
      ..addFile(ArchiveFile('patch.txt', pBytes.length, pBytes))
      ..addFile(ArchiveFile('$cls.smali', sBytes.length, sBytes));
    for (final e in extras) {
      final eBytes = utf8.encode(e.value);
      archive.addFile(ArchiveFile(e.key, eBytes.length, eBytes));
    }
    final zipped = ZipEncoder().encode(archive);
    final zipName = 'Bomoko_${t.tag}_${cls.substring(cls.length - 6)}.zip';
    return PatchResult(cls, zipName, patch, out, Uint8List.fromList(zipped!), extraSmali: extras);
  }
}
