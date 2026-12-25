import 'dart:convert';

import 'package:http/http.dart' as http;

class GithubApiException implements Exception {
  final String message;
  GithubApiException(this.message);
  @override
  String toString() => message;
}

/// Appels à l'API GitHub avec un jeton à droits limités (variables + actions).
/// Le jeton ne quitte jamais le téléphone : il est lu depuis le stockage
/// sécurisé et joint directement à chaque requête HTTPS.
class GithubApi {
  final String token;
  final String repo; // "proprietaire/depot"

  const GithubApi({required this.token, required this.repo});

  Map<String, String> get _headers => {
        'Authorization': 'Bearer $token',
        'Accept': 'application/vnd.github+json',
        'X-GitHub-Api-Version': '2022-11-28',
      };

  Uri _u(String path) => Uri.parse('https://api.github.com/repos/$repo/$path');

  Future<void> setVariable(String name, String value) async {
    final getRes = await http
        .get(_u('actions/variables/$name'), headers: _headers)
        .timeout(const Duration(seconds: 20));
    final exists = getRes.statusCode == 200;
    final res = exists
        ? await http
            .patch(_u('actions/variables/$name'),
                headers: _headers, body: jsonEncode({'name': name, 'value': value}))
            .timeout(const Duration(seconds: 20))
        : await http
            .post(_u('actions/variables'),
                headers: _headers, body: jsonEncode({'name': name, 'value': value}))
            .timeout(const Duration(seconds: 20));
    if (res.statusCode >= 300) {
      throw GithubApiException(_explain(res.statusCode, res.body));
    }
  }

  /// Déclenche le workflow (nécessite `workflow_dispatch:` dans le .yml).
  Future<void> runWorkflow(String fileName, {String ref = 'main'}) async {
    final res = await http
        .post(_u('actions/workflows/$fileName/dispatches'),
            headers: _headers, body: jsonEncode({'ref': ref}))
        .timeout(const Duration(seconds: 20));
    if (res.statusCode >= 300) {
      throw GithubApiException(_explain(res.statusCode, res.body));
    }
  }

  String _explain(int code, String body) {
    if (code == 401) return 'Jeton invalide ou expiré.';
    if (code == 404) return 'Dépôt, variable ou workflow introuvable (vérifiez le nom).';
    if (code == 403) return 'Jeton sans les droits nécessaires (Variables + Actions).';
    return 'Erreur GitHub ($code).';
  }
}
