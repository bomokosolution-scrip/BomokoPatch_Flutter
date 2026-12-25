import 'dart:convert';
import 'dart:math';

import 'package:http/http.dart' as http;

class FirebaseAdminException implements Exception {
  final String message;
  FirebaseAdminException(this.message);
  @override
  String toString() => message;
}

class License {
  final String key;
  final bool active;
  final String? deviceId;
  const License(this.key, this.active, this.deviceId);
}

/// Client REST pour la base Firebase (pas de SDK : juste des requêtes HTTPS,
/// comme le patch lui-même). Nécessite un compte e-mail/mot de passe créé
/// dans Firebase Authentication (méthode « E-mail/mot de passe »).
class FirebaseApi {
  final String dbUrl; // https://xxx-default-rtdb.firebaseio.com
  final String apiKey; // clé Web API du projet Firebase
  String? _idToken;

  FirebaseApi({required this.dbUrl, required this.apiKey});

  String get _base => dbUrl.endsWith('/') ? dbUrl.substring(0, dbUrl.length - 1) : dbUrl;

  Future<void> signIn(String email, String password) async {
    final uri = Uri.parse(
        'https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=$apiKey');
    final res = await http
        .post(uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'email': email, 'password': password, 'returnSecureToken': true}))
        .timeout(const Duration(seconds: 20));
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    if (res.statusCode != 200) {
      final err = (body['error']?['message'] ?? 'Échec de connexion').toString();
      throw FirebaseAdminException(_friendlyAuthError(err));
    }
    _idToken = body['idToken'] as String;
  }

  String _friendlyAuthError(String code) {
    if (code.contains('EMAIL_NOT_FOUND') || code.contains('INVALID_PASSWORD') || code.contains('INVALID_LOGIN_CREDENTIALS')) {
      return 'E-mail ou mot de passe incorrect.';
    }
    if (code.contains('USER_DISABLED')) return 'Ce compte a été désactivé.';
    if (code.contains('API key not valid') || code.contains('API_KEY')) {
      return 'Clé Web API Firebase invalide.';
    }
    return 'Connexion refusée ($code).';
  }

  bool get isSignedIn => _idToken != null;

  Uri _path(String path) => Uri.parse('$_base/$path.json?auth=$_idToken');

  Future<Map<String, dynamic>> _get(String path) async {
    final res = await http.get(_path(path)).timeout(const Duration(seconds: 20));
    if (res.statusCode != 200) {
      throw FirebaseAdminException('Erreur Firebase (${res.statusCode}).');
    }
    final decoded = jsonDecode(res.body.isEmpty ? 'null' : res.body);
    if (decoded is Map) return decoded.cast<String, dynamic>();
    return {};
  }

  Future<void> _patch(String path, Map<String, dynamic> data) async {
    final res = await http
        .patch(_path(path), body: jsonEncode(data))
        .timeout(const Duration(seconds: 20));
    if (res.statusCode != 200) {
      throw FirebaseAdminException('Écriture refusée (${res.statusCode}). Vérifiez les règles.');
    }
  }

  Future<void> _put(String path, Object? data) async {
    final res =
        await http.put(_path(path), body: jsonEncode(data)).timeout(const Duration(seconds: 20));
    if (res.statusCode != 200) {
      throw FirebaseAdminException('Écriture refusée (${res.statusCode}). Vérifiez les règles.');
    }
  }

  Future<void> _delete(String path) async {
    final res = await http.delete(_path(path)).timeout(const Duration(seconds: 20));
    if (res.statusCode != 200) {
      throw FirebaseAdminException('Suppression refusée (${res.statusCode}).');
    }
  }

  // ---------------------------------------------------------------- Licences
  Future<List<License>> listLicenses() async {
    final data = await _get('licenses');
    final out = <License>[];
    data.forEach((k, v) {
      if (v is Map) {
        out.add(License(k, v['active'] == true, v['deviceId'] as String?));
      }
    });
    out.sort((a, b) => a.key.compareTo(b.key));
    return out;
  }

  static String generateKey({int groups = 4, int groupLen = 4}) {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; // sans O/0/I/1 (confusion)
    final r = Random.secure();
    final parts = List.generate(
        groups, (_) => List.generate(groupLen, (_) => chars[r.nextInt(chars.length)]).join());
    return parts.join('-');
  }

  Future<String> createLicense({String? key, String? note}) async {
    final k = key ?? generateKey();
    await _put('licenses/$k', {'active': true, if (note != null && note.isNotEmpty) 'note': note});
    return k;
  }

  Future<void> setActive(String key, bool active) => _patch('licenses/$key', {'active': active});

  Future<void> freeDevice(String key) => _delete('licenses/$key/deviceId');

  Future<void> deleteLicense(String key) => _delete('licenses/$key');

  // --------------------------------------------------------- Config distant
  Future<Map<String, dynamic>> getToastConfig() async => await _get('config/toast');

  Future<void> publishToast(String message) async {
    final cur = await getToastConfig();
    final id = ((cur['id'] as num?)?.toInt() ?? 0) + 1;
    await _put('config/toast', {'message': message, 'id': id});
  }

  Future<Map<String, dynamic>> getUpdateConfig() async => await _get('config/update');

  Future<void> publishUpdate({
    required String title,
    required String message,
    required String button,
    required String link,
    required bool force,
  }) async {
    final cur = await getUpdateConfig();
    final id = ((cur['id'] as num?)?.toInt() ?? 0) + 1;
    await _put('config/update', {
      'id': id,
      'title': title,
      'message': message,
      'button': button,
      'link': link,
      'force': force,
    });
  }
}
