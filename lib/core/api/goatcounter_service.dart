import 'dart:convert';

import 'package:http/http.dart' as http;

class GoatCounterService {
  static const _counterBaseUrl =
      'https://ahmedelshora.goatcounter.com/counter/';
  static const _portfolioPath = '/Elshora-portfolio/';

  Future<String?> fetchPortfolioCount() async {
    final endpoint = Uri.parse(
      '$_counterBaseUrl${Uri.encodeComponent(_portfolioPath)}.json',
    );

    try {
      final response = await http.get(endpoint).timeout(
            const Duration(seconds: 8),
          );
      if (response.statusCode != 200) return null;

      final payload = jsonDecode(response.body);
      final count = payload is Map<String, dynamic> ? payload['count'] : null;
      return count?.toString();
    } catch (_) {
      return null;
    }
  }
}
