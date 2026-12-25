import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Tout ce qui est écrit ici reste dans le trousseau sécurisé du téléphone
/// (Keystore Android / Keychain iOS) : jamais en clair, jamais envoyé ailleurs
/// que vers les API que l'utilisateur configure lui-même (Firebase, GitHub).
class AdminStore {
  static const _s = FlutterSecureStorage();

  static const _kDbUrl = 'admin_db_url';
  static const _kApiKey = 'admin_api_key';
  static const _kEmail = 'admin_email';
  static const _kPassword = 'admin_password';
  static const _kGhToken = 'admin_gh_token';
  static const _kGhRepo = 'admin_gh_repo'; // "owner/repo"

  static Future<void> setFirebase(String dbUrl, String apiKey) async {
    await _s.write(key: _kDbUrl, value: dbUrl.trim());
    await _s.write(key: _kApiKey, value: apiKey.trim());
  }

  static Future<void> setCredentials(String email, String password) async {
    await _s.write(key: _kEmail, value: email.trim());
    await _s.write(key: _kPassword, value: password);
  }

  static Future<void> setGithub(String token, String repo) async {
    await _s.write(key: _kGhToken, value: token.trim());
    await _s.write(key: _kGhRepo, value: repo.trim());
  }

  static Future<Map<String, String?>> readAll() async {
    return {
      'dbUrl': await _s.read(key: _kDbUrl),
      'apiKey': await _s.read(key: _kApiKey),
      'email': await _s.read(key: _kEmail),
      'password': await _s.read(key: _kPassword),
      'ghToken': await _s.read(key: _kGhToken),
      'ghRepo': await _s.read(key: _kGhRepo),
    };
  }

  static Future<void> clear() async => _s.deleteAll();
}
