import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Tatetannya Abang dali tugac
  static const String baseUrl =
      'https://api.spaceflightnewsapi.net/v4/articles/?limit=20';

  Future<List<dynamic>> fetchNews() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        // Ambil data 'results' dali cecolokan API-nya
        final Map<String, dynamic> data = json.decode(response.body);
        return data['results'];
      } else {
        throw Exception('Gagay nangkep belita, cayang!');
      }
    } catch (e) {
      throw Exception('Elow: $e');
    }
  }
}
