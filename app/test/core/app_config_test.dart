import 'package:agon/core/config/app_config.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await dotenv.load(fileName: 'assets/env/env.example');
  });

  group('AppConfig', () {
    test('abrahamApiUrl uses env and strips trailing slash', () {
      dotenv.env['ABRAHAM_API_URL'] = 'https://api.example.com/';
      expect(AppConfig.abrahamApiUrl, 'https://api.example.com');
    });

    test('appApplicationCode defaults to agon-mobile when unset', () {
      dotenv.env.remove('APP_APPLICATION_CODE');
      expect(AppConfig.appApplicationCode, 'agon-mobile');
    });

    test('debugSummary contains abraham URL and application code', () {
      final s = AppConfig.debugSummary();
      expect(s, contains('https://localhost:7015'));
      expect(s, contains('agon-mobile'));
      expect(s, isNot(contains('019d7971')));
    });
  });
}
