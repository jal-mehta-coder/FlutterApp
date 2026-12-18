import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_app/services/event_service.dart';

void main() {
  for (final address in [
    'http://127.0.0.1:8000',
    'http://localhost:8000',
    'http://10.0.2.2:8000',
    'http://[::1]:8000',
  ]) {
    test('bundled $address uses Supabase', () {
      dotenv.loadFromString(envString: 'API_BASE_URL=$address');
      expect(EventService.configuredBaseUrl, isNull);
    });
  }

  test('public API URL remains supported', () {
    dotenv.loadFromString(envString: 'API_BASE_URL=https://api.example.com/');
    expect(EventService.configuredBaseUrl, 'https://api.example.com');
  });
}
