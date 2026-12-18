import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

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

    if (resolved.isEmpty) {
      return null;
    }

    return resolved.endsWith('/')
        ? resolved.substring(0, resolved.length - 1)
        : resolved;
  }

  Future<List<Event>> getEvents([String? category]) async {
    final apiUrl = _overrideBaseUrl ?? configuredBaseUrl;

    if (apiUrl == null || apiUrl.trim().isEmpty) {
      throw Exception('API_BASE_URL is not configured');
    }

    return _fetchFromBaseUrl(apiUrl, category);
  }

  Future<List<Event>> _fetchFromBaseUrl(
    String targetBaseUrl,
    String? category,
  ) async {
    final uri = Uri.parse('$targetBaseUrl/events');

    final url = (category != null && category.isNotEmpty)
        ? uri.replace(queryParameters: {'category': category})
        : uri;

    final response = await _client
        .get(url)
        .timeout(const Duration(seconds: 90));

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
