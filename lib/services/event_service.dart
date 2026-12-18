import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/event.dart';

class EventService {
  static const String _compileTimeBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
  );

  final http.Client _client;
  final String? _overrideBaseUrl;

  EventService({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        _overrideBaseUrl = baseUrl;

  static String? get configuredBaseUrl {
    final rawUrl = _compileTimeBaseUrl.isNotEmpty
        ? _compileTimeBaseUrl
        : (dotenv.isInitialized ? dotenv.env['API_BASE_URL'] ?? '' : '');

    final resolved = rawUrl.trim();
    if (resolved.isEmpty) return null;
    final uri = Uri.tryParse(resolved);
    // Local addresses in bundled .env files cannot reach the developer's PC
    // from an installed app. Explicit --dart-define values remain available
    // for development environments with port forwarding.
    if (_compileTimeBaseUrl.isEmpty &&
        (uri == null ||
            uri.host == 'localhost' ||
            uri.host == '127.0.0.1' ||
            uri.host == '10.0.2.2' ||
            uri.host == '::1')) {
      return null;
    }

    return resolved.endsWith('/')
        ? resolved.substring(0, resolved.length - 1)
        : resolved;
  }

  Future<List<Event>> getEvents([String? category]) async {
    if (_overrideBaseUrl != null) {
      return _fetchFromBaseUrl(_overrideBaseUrl, category);
    }

    final apiUrl = configuredBaseUrl;
    if (apiUrl != null) {
      return _fetchFromBaseUrl(apiUrl, category);
    }

    var query = Supabase.instance.client.from('events').select();
    if (category != null && category.isNotEmpty) {
      query = query.ilike('category', category);
    }
    final rows = await query.order('id').timeout(const Duration(seconds: 10));
    return rows.map(Event.fromJson).toList();
  }

  Future<List<Event>> _fetchFromBaseUrl(
    String targetBaseUrl,
    String? category,
  ) async {
    final uri = Uri.parse('$targetBaseUrl/events');
    final url = (category != null && category.isNotEmpty)
        ? uri.replace(queryParameters: {'category': category})
        : uri;

    final response = await _client.get(url).timeout(const Duration(seconds: 6));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(utf8.decode(response.bodyBytes));
      return data
          .map((json) => Event.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to fetch events (${response.statusCode})');
    }
  }
}
