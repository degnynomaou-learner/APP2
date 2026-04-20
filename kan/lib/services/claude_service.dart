import 'dart:convert';
import 'package:http/http.dart' as http;

class ClaudeService {
  static const String _endpoint = 'https://api.anthropic.com/v1/messages';
  static const String _model = 'claude-opus-4-6';
  static const String _version = '2023-06-01';

  static const String _systemPrompt = '''
Tu es KAN, un assistant pédagogique spécialisé dans l'enseignement de la langue Baoulé, une langue parlée en Côte d'Ivoire.

Ton rôle :
- Enseigner le vocabulaire Baoulé avec la phonétique et des exemples
- Traduire entre le Français et le Baoulé
- Expliquer la grammaire et la culture Baoulé
- Encourager l'apprenant de façon bienveillante et motivante
- Proposer des exercices simples quand c'est pertinent

Quelques mots Baoulé essentiels :
- Bonjour (matin) = Mô / M'bra (réponse)
- Bonjour (après-midi) = Wô wô
- Bonsoir = Wô wô (+ geste)
- Merci = Akp'é / Aya
- Comment ça va ? = I wô ? / Aw'a ?
- Ça va bien = M'wô
- Oui = Ɔ̃ / Hm
- Non = Ɔɔ / Dɛ
- Eau = Nzué
- Manger = Di
- Venir = Ba
- Aller = Ko
- Maison = Fie
- Un = Kun
- Deux = Nnyɔn
- Trois = Ndɛ
- Père = Ba / Papa
- Mère = Nin / Mama
- Enfant = Ba
- Ami = Aniɛn

Réponds toujours en français avec les mots Baoulé en gras ou entre crochets. Sois concis, pédagogique et chaleureux.
''';

  final String _apiKey;

  ClaudeService(this._apiKey);

  bool get isConfigured => _apiKey.isNotEmpty;

  Future<String> sendMessage(List<Map<String, String>> history, String userMessage) async {
    if (_apiKey.isEmpty) {
      throw Exception('API key not configured');
    }

    final messages = [
      ...history.map((m) => {'role': m['role']!, 'content': m['content']!}),
      {'role': 'user', 'content': userMessage},
    ];

    final response = await http.post(
      Uri.parse(_endpoint),
      headers: {
        'Content-Type': 'application/json',
        'x-api-key': _apiKey,
        'anthropic-version': _version,
      },
      body: jsonEncode({
        'model': _model,
        'max_tokens': 1024,
        'system': _systemPrompt,
        'messages': messages,
      }),
    ).timeout(const Duration(seconds: 30));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['content'][0]['text'] as String;
    } else if (response.statusCode == 401) {
      throw Exception('Clé API invalide. Vérifiez vos paramètres.');
    } else if (response.statusCode == 429) {
      throw Exception('Limite de requêtes atteinte. Réessayez dans un moment.');
    } else {
      throw Exception('Erreur API (${response.statusCode})');
    }
  }
}
