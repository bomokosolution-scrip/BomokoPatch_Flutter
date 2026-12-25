import 'package:flutter/material.dart';

import '../admin/admin_store.dart';
import '../admin/firebase_api.dart';
import '../admin/github_api.dart';
import '../theme.dart';
import '../widgets.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

enum _Tab { licenses, messages, github }

class _AdminScreenState extends State<AdminScreen> {
  final dbUrlCtrl = TextEditingController();
  final apiKeyCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final ghTokenCtrl = TextEditingController();
  final ghRepoCtrl = TextEditingController();

  FirebaseApi? api;
  bool loading = true;
  bool busy = false;
  bool showSettings = false;
  String? error;
  _Tab tab = _Tab.licenses;

  List<License> licenses = [];
  String toastMessage = '';
  int toastId = 0;
  final updTitle = TextEditingController();
  final updMessage = TextEditingController();
  final updButton = TextEditingController(text: 'Mettre à jour');
  final updLink = TextEditingController();
  bool updForce = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in [
      dbUrlCtrl,
      apiKeyCtrl,
      emailCtrl,
      passCtrl,
      ghTokenCtrl,
      ghRepoCtrl,
      updTitle,
      updMessage,
      updButton,
      updLink,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  void _toast(String m) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(m)));
  }

  Future<void> _load() async {
    final s = await AdminStore.readAll();
    dbUrlCtrl.text = s['dbUrl'] ?? '';
    apiKeyCtrl.text = s['apiKey'] ?? '';
    emailCtrl.text = s['email'] ?? '';
    passCtrl.text = s['password'] ?? '';
    ghTokenCtrl.text = s['ghToken'] ?? '';
    ghRepoCtrl.text = s['ghRepo'] ?? '';
    setState(() {
      loading = false;
      showSettings = dbUrlCtrl.text.isEmpty || apiKeyCtrl.text.isEmpty || emailCtrl.text.isEmpty;
    });
    if (!showSettings) {
      await _signIn();
    }
  }

  Future<void> _saveSettingsAndSignIn() async {
    if (dbUrlCtrl.text.trim().isEmpty || apiKeyCtrl.text.trim().isEmpty || emailCtrl.text.trim().isEmpty) {
      _toast('Renseignez au moins l\u2019URL, la clé Web API et l\u2019e-mail.');
      return;
    }
    await AdminStore.setFirebase(dbUrlCtrl.text, apiKeyCtrl.text);
    await AdminStore.setCredentials(emailCtrl.text, passCtrl.text);
    await AdminStore.setGithub(ghTokenCtrl.text, ghRepoCtrl.text);
    setState(() => showSettings = false);
    await _signIn();
  }

  Future<void> _signIn() async {
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final a = FirebaseApi(dbUrl: dbUrlCtrl.text.trim(), apiKey: apiKeyCtrl.text.trim());
      await a.signIn(emailCtrl.text.trim(), passCtrl.text);
      api = a;
      await _refreshAll();
    } catch (e) {
      setState(() => error = e.toString());
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _refreshAll() async {
    final a = api;
    if (a == null) return;
    try {
      final l = await a.listLicenses();
      final t = await a.getToastConfig();
      final u = await a.getUpdateConfig();
      if (!mounted) return;
      setState(() {
        licenses = l;
        toastMessage = (t['message'] ?? '').toString();
        toastId = (t['id'] as num?)?.toInt() ?? 0;
        updTitle.text = (u['title'] ?? '').toString();
        updMessage.text = (u['message'] ?? '').toString();
        updButton.text = (u['button'] ?? 'Mettre à jour').toString();
        updLink.text = (u['link'] ?? '').toString();
        updForce = u['force'] == true;
      });
    } catch (e) {
      _toast('Chargement impossible : $e');
    }
  }

  Future<void> _run(Future<void> Function() action, {String? okMsg}) async {
    setState(() => busy = true);
    try {
      await action();
      if (okMsg != null) _toast(okMsg);
      await _refreshAll();
    } catch (e) {
      _toast(e.toString());
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: BackdropGlow()),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 4, 12, 0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                      const Expanded(
                        child: Text('Panel admin',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                      ),
                      IconButton(
                        icon: const Icon(Icons.settings_outlined),
                        onPressed: () => setState(() => showSettings = !showSettings),
                      ),
                    ],
                  ),
                ),
                if (loading)
                  const Expanded(child: Center(child: CircularProgressIndicator()))
                else
                  Expanded(
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 30),
                      children: [
                        if (showSettings) _settingsCard(),
                        if (!showSettings && api == null) _signInCard(),
                        if (!showSettings && api != null) ..._signedInContent(),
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

  Widget _settingsCard() {
    return GlassCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Connexion Firebase', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text('Un compte « E-mail/mot de passe » créé dans Firebase Authentication, avec accès à cette base.',
            style: TextStyle(fontSize: 12.5, color: col(Pal.sub))),
        const SizedBox(height: 16),
        TextField(
            controller: dbUrlCtrl,
            decoration: const InputDecoration(
                labelText: 'URL de la base', hintText: 'https://…firebaseio.com')),
        const SizedBox(height: 12),
        TextField(controller: apiKeyCtrl, decoration: const InputDecoration(labelText: 'Clé Web API')),
        const SizedBox(height: 12),
        TextField(
            controller: emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'E-mail admin')),
        const SizedBox(height: 12),
        TextField(
            controller: passCtrl,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Mot de passe')),
        const SizedBox(height: 22),
        const Text('GitHub (optionnel)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text('Jeton à droits limités : Variables et Actions du dépôt uniquement.',
            style: TextStyle(fontSize: 12.5, color: col(Pal.sub))),
        const SizedBox(height: 16),
        TextField(
            controller: ghRepoCtrl,
            decoration:
                const InputDecoration(labelText: 'Dépôt', hintText: 'proprietaire/depot')),
        const SizedBox(height: 12),
        TextField(
            controller: ghTokenCtrl,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Jeton GitHub (ghp_…)')),
        const SizedBox(height: 22),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(error!, style: TextStyle(color: col(Pal.danger), fontSize: 13)),
          ),
        GradientButton(
          label: 'Enregistrer et se connecter',
          icon: Icons.login_rounded,
          loading: busy,
          onPressed: _saveSettingsAndSignIn,
        ),
      ]),
    );
  }

  Widget _signInCard() {
    return GlassCard(
      child: Column(children: [
        const Icon(Icons.admin_panel_settings_outlined, size: 40),
        const SizedBox(height: 10),
        const Text('Connexion au panel admin', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        if (error != null) ...[
          const SizedBox(height: 10),
          Text(error!, textAlign: TextAlign.center, style: TextStyle(color: col(Pal.danger), fontSize: 13)),
        ],
        const SizedBox(height: 18),
        GradientButton(label: 'Se connecter', icon: Icons.login_rounded, loading: busy, onPressed: _signIn),
      ]),
    );
  }

  List<Widget> _signedInContent() {
    return [
      Row(children: [
        Expanded(child: _tabChip('Licences', _Tab.licenses, Icons.vpn_key_rounded)),
        const SizedBox(width: 8),
        Expanded(child: _tabChip('Messages', _Tab.messages, Icons.campaign_rounded)),
        const SizedBox(width: 8),
        Expanded(child: _tabChip('GitHub', _Tab.github, Icons.hub_rounded)),
      ]),
      const SizedBox(height: 18),
      if (tab == _Tab.licenses) _licensesSection(),
      if (tab == _Tab.messages) _messagesSection(),
      if (tab == _Tab.github) _githubSection(),
    ];
  }

  Widget _tabChip(String label, _Tab value, IconData icon) {
    final sel = tab == value;
    return PressableScale(
      onTap: () => setState(() => tab = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          gradient: sel ? brandGradient() : null,
          color: sel ? null : col(Pal.card2),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: sel ? Colors.transparent : col(Pal.stroke)),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 18, color: sel ? Colors.white : col(Pal.sub)),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 11.5, color: sel ? Colors.white : col(Pal.sub))),
        ]),
      ),
    );
  }

  // --------------------------------------------------------------- Licences
  Widget _licensesSection() {
    return Column(children: [
      GradientButton(
        label: 'Créer une nouvelle clé',
        icon: Icons.add_circle_outline_rounded,
        loading: busy,
        onPressed: () => _run(() async {
          final k = await api!.createLicense();
          _toast('Clé créée : $k');
        }),
      ),
      const SizedBox(height: 18),
      if (licenses.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Text('Aucune clé pour le moment.', style: TextStyle(color: col(Pal.muted))),
        )
      else
        for (final l in licenses) _licenseRow(l),
    ]);
  }

  Widget _licenseRow(License l) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(
              child: SelectableText(l.key,
                  style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.w700, fontSize: 14.5)),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: col(l.active ? Pal.ok : Pal.danger, 0.18),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(l.active ? 'Active' : 'Désactivée',
                  style: TextStyle(fontSize: 11.5, color: col(l.active ? Pal.ok : Pal.danger))),
            ),
          ]),
          const SizedBox(height: 6),
          Text(
            l.deviceId == null || l.deviceId!.isEmpty
                ? 'Pas encore associée à un appareil'
                : 'Appareil : ${l.deviceId!.substring(0, l.deviceId!.length.clamp(0, 10))}…',
            style: TextStyle(fontSize: 12, color: col(Pal.sub)),
          ),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(
              child: OutlineAction(
                label: l.active ? 'Désactiver' : 'Activer',
                icon: l.active ? Icons.block_rounded : Icons.check_circle_outline_rounded,
                onPressed: () => _run(() => api!.setActive(l.key, !l.active)),
              ),
            ),
            if (l.deviceId != null && l.deviceId!.isNotEmpty) ...[
              const SizedBox(width: 8),
              Expanded(
                child: OutlineAction(
                  label: 'Libérer',
                  icon: Icons.phonelink_erase_rounded,
                  onPressed: () => _run(() => api!.freeDevice(l.key)),
                ),
              ),
            ],
          ]),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => _confirmDelete(l.key),
              icon: Icon(Icons.delete_outline_rounded, size: 18, color: col(Pal.danger)),
              label: Text('Supprimer', style: TextStyle(color: col(Pal.danger), fontSize: 13)),
            ),
          ),
        ]),
      ),
    );
  }

  Future<void> _confirmDelete(String key) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Supprimer cette clé ?'),
        content: Text('« $key » sera définitivement supprimée.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Annuler')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Supprimer')),
        ],
      ),
    );
    if (ok == true) {
      await _run(() => api!.deleteLicense(key));
    }
  }

  // --------------------------------------------------------- Config distant
  Widget _messagesSection() {
    final toastCtrl = TextEditingController(text: toastMessage);
    return Column(children: [
      GlassCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Toast à distance', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('Envoyé à toutes les applications patchées avec le modèle « Toast en ligne ». Version actuelle : $toastId.',
              style: TextStyle(fontSize: 12, color: col(Pal.sub))),
          const SizedBox(height: 14),
          TextField(
            controller: toastCtrl,
            minLines: 2,
            maxLines: 4,
            decoration: const InputDecoration(labelText: 'Message'),
          ),
          const SizedBox(height: 16),
          GradientButton(
            label: 'Publier le toast',
            icon: Icons.campaign_rounded,
            loading: busy,
            onPressed: () => _run(() => api!.publishToast(toastCtrl.text.trim()), okMsg: 'Toast publié'),
          ),
        ]),
      ),
      const SizedBox(height: 18),
      GlassCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Mise à jour à distance', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('Affichée par le modèle « Mise à jour en ligne ».', style: TextStyle(fontSize: 12, color: col(Pal.sub))),
          const SizedBox(height: 14),
          TextField(controller: updTitle, decoration: const InputDecoration(labelText: 'Titre')),
          const SizedBox(height: 12),
          TextField(
              controller: updMessage,
              minLines: 2,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Message')),
          const SizedBox(height: 12),
          TextField(controller: updButton, decoration: const InputDecoration(labelText: 'Bouton')),
          const SizedBox(height: 12),
          TextField(
              controller: updLink,
              decoration: const InputDecoration(labelText: 'Lien (ex. Play Store)', hintText: 'https://…')),
          const SizedBox(height: 10),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Mise à jour obligatoire', style: TextStyle(fontSize: 14.5)),
            value: updForce,
            activeColor: col(Pal.cyan),
            onChanged: (b) => setState(() => updForce = b),
          ),
          const SizedBox(height: 10),
          GradientButton(
            label: 'Publier la mise à jour',
            icon: Icons.system_update_rounded,
            loading: busy,
            onPressed: () => _run(
                () => api!.publishUpdate(
                      title: updTitle.text.trim(),
                      message: updMessage.text.trim(),
                      button: updButton.text.trim().isEmpty ? 'Mettre à jour' : updButton.text.trim(),
                      link: updLink.text.trim(),
                      force: updForce,
                    ),
                okMsg: 'Mise à jour publiée'),
          ),
        ]),
      ),
    ]);
  }

  // ------------------------------------------------------------------ GitHub
  Widget _githubSection() {
    return GlassCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Dépôt GitHub', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Text(ghRepoCtrl.text.isEmpty ? 'Non configuré — ouvrez les réglages.' : ghRepoCtrl.text,
            style: TextStyle(fontSize: 13, color: col(Pal.sub))),
        const SizedBox(height: 18),
        const Text('Variable CONFIG_URL', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        _ghValueField(),
        const SizedBox(height: 18),
        OutlineAction(
          label: 'Relancer le build (Build APK)',
          icon: Icons.play_circle_outline_rounded,
          onPressed: () => _run(
              () => GithubApi(token: ghTokenCtrl.text.trim(), repo: ghRepoCtrl.text.trim())
                  .runWorkflow('build.yml'),
              okMsg: 'Build relancé sur GitHub'),
        ),
      ]),
    );
  }

  Widget _ghValueField() {
    final c = TextEditingController(text: dbUrlCtrl.text);
    return Column(children: [
      TextField(
          controller: c,
          decoration: const InputDecoration(labelText: 'Nouvelle valeur', hintText: 'https://…')),
      const SizedBox(height: 12),
      GradientButton(
        label: 'Mettre à jour sur GitHub',
        icon: Icons.cloud_upload_outlined,
        loading: busy,
        onPressed: () {
          if (ghTokenCtrl.text.trim().isEmpty || ghRepoCtrl.text.trim().isEmpty) {
            _toast('Renseignez le jeton et le dépôt dans les réglages.');
            return;
          }
          return _run(
              () => GithubApi(token: ghTokenCtrl.text.trim(), repo: ghRepoCtrl.text.trim())
                  .setVariable('CONFIG_URL', c.text.trim()),
              okMsg: 'Variable mise à jour');
        },
      ),
    ]);
  }
}
