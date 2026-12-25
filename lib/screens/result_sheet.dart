import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../generator.dart';
import '../theme.dart';
import '../widgets.dart';

class ResultSheet extends StatefulWidget {
  final PatchResult result;
  const ResultSheet({super.key, required this.result});

  @override
  State<ResultSheet> createState() => _ResultSheetState();
}

class _ResultSheetState extends State<ResultSheet> {
  String? savedPath;

  void _msg(String s) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(s)));
  }

  Future<void> _save() async {
    try {
      final p = await FilePicker.platform.saveFile(
        dialogTitle: 'Enregistrer le patch',
        fileName: widget.result.zipName,
        type: FileType.custom,
        allowedExtensions: const ['zip'],
        bytes: widget.result.zip,
      );
      if (!mounted) return;
      if (p != null) {
        setState(() => savedPath = p);
        _msg('Patch enregistré');
      }
    } catch (e) {
      if (mounted) _msg('Enregistrement impossible : $e');
    }
  }

  Future<void> _share() async {
    try {
      final dir = await getTemporaryDirectory();
      final f = File('${dir.path}/${widget.result.zipName}');
      await f.writeAsBytes(widget.result.zip, flush: true);
      await Share.shareXFiles(
        [XFile(f.path, mimeType: 'application/zip')],
        text: 'Patch ${widget.result.cls}',
      );
    } catch (e) {
      if (mounted) _msg('Partage impossible : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.result;
    final kb = (r.zip.length / 1024).toStringAsFixed(1);
    return Container(
      padding: EdgeInsets.fromLTRB(22, 10, 22, 22 + MediaQuery.of(context).padding.bottom),
      decoration: BoxDecoration(
        color: col(Pal.card),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
        border: Border.all(color: col(Pal.stroke)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 42,
            height: 4,
            decoration: BoxDecoration(color: col(Pal.stroke), borderRadius: BorderRadius.circular(4)),
          ),
          SizedBox(
            height: 130,
            child: Lottie.asset(
              'assets/lottie/success.json',
              repeat: false,
              errorBuilder: (c, e, s) => Icon(Icons.check_circle_rounded, size: 80, color: col(Pal.ok)),
            ),
          ),
          const Text('Patch prêt !', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text('${r.zipName}  •  $kb Ko',
              textAlign: TextAlign.center, style: TextStyle(color: col(Pal.sub), fontSize: 13.5)),
          if (savedPath != null) ...[
            const SizedBox(height: 6),
            Text(savedPath!,
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: col(Pal.ok), fontSize: 12)),
          ],
          const SizedBox(height: 22),
          GradientButton(label: 'Enregistrer le .zip', icon: Icons.download_rounded, onPressed: _save),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: OutlineAction(label: 'Partager', icon: Icons.ios_share_rounded, onPressed: _share)),
              const SizedBox(width: 12),
              Expanded(
                child: OutlineAction(
                  label: 'Code',
                  icon: Icons.code_rounded,
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (_) => CodeSheet(result: r),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CodeSheet extends StatelessWidget {
  final PatchResult result;
  const CodeSheet({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.8,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scroll) {
        return Container(
          decoration: BoxDecoration(
            color: col(Pal.card),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            border: Border.all(color: col(Pal.stroke)),
          ),
          child: ListView(
            controller: scroll,
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 30),
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(color: col(Pal.stroke), borderRadius: BorderRadius.circular(4)),
                ),
              ),
              const SizedBox(height: 16),
              const Text('patch.txt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              _code(result.patchTxt),
              const SizedBox(height: 22),
              Text('${result.cls}.smali', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              _code(result.smali),
              for (final e in result.extraSmali) ...[
                const SizedBox(height: 22),
                Text(e.key, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                _code(e.value),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _code(String s) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: col(Pal.bg),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: col(Pal.stroke)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SelectableText(
          s,
          style: TextStyle(fontFamily: 'monospace', fontSize: 11.5, color: col(0xC9D1F5), height: 1.4),
        ),
      ),
    );
  }
}
