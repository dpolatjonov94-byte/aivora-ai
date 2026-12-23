
import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  final String supabaseUrl;
  final String supabaseKey;

  AIService({
    required this.supabaseUrl,
    required this.supabaseKey,
  });

  Future<String> sendMessage(String message) async {
    final url = Uri.parse(
      '$supabaseUrl/functions/v1/chat',
    );

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'apikey': supabaseKey,
        'Authorization': 'Bearer $supabaseKey',
      },
      body: jsonEncode({
        'message': message,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['reply'] ?? 'No response received.';
    }

    throw Exception('AI service error: ${response.statusCode}');
  }
}
