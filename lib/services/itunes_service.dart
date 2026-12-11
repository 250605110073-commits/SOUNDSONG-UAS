
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/itunes_song.dart';

class ItunesService {
  static const String _baseUrl = 'https://itunes.apple.com/search';

  Future<List<ItunesSong>> searchSongs(
    String query, {
    int limit = 30,
    String country = 'US',
  }) async {
    final searchQuery = query.trim().isEmpty ? 'music' : query.trim();

    final uri = Uri.parse(_baseUrl).replace(
      queryParameters: {
        'term': searchQuery,
        'entity': 'song',
        'limit': limit.toString(),
        'country': country,
      },
    );

    try {
      final response = await http.get(uri);

      if (response.statusCode != 200) {
        throw Exception(
          'Gagal mengambil data lagu. Status: ${response.statusCode}',
        );
      }

      final Map<String, dynamic> data =
          jsonDecode(response.body) as Map<String, dynamic>;

      final List<dynamic> results =
          data['results'] as List<dynamic>? ?? [];

      return results
          .whereType<Map<String, dynamic>>()
          .map((json) => ItunesSong.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Terjadi kesalahan saat mengakses iTunes API: $e');
    }
  }
}
