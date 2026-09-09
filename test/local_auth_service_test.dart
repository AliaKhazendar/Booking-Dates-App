import 'package:booking_dates/services/local_auth_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('register stores a password verifier instead of plain text', () async {
    await LocalAuthService.instance.register(
      name: 'Student',
      email: 'student@example.com',
      password: 'test-password',
    );

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('user_password'), isNull);
    expect(prefs.getString('user_password_hash'), isNotEmpty);
    expect(prefs.getString('user_password_salt'), isNotEmpty);
    expect(await LocalAuthService.instance.isLoggedIn(), isTrue);
  });

  test('login accepts the correct password and rejects a wrong one', () async {
    await LocalAuthService.instance.register(
      name: 'Student',
      email: 'student@example.com',
      password: 'test-password',
    );
    await LocalAuthService.instance.logout();

    expect(
      await LocalAuthService.instance.login(
        email: 'student@example.com',
        password: 'wrong-password',
      ),
      LoginResult.invalidCredentials,
    );
    expect(
      await LocalAuthService.instance.login(
        email: 'student@example.com',
        password: 'test-password',
      ),
      LoginResult.success,
    );
  });

  test(
    'legacy plain-text passwords migrate after a successful login',
    () async {
      SharedPreferences.setMockInitialValues({
        'user_name': 'Student',
        'user_email': 'student@example.com',
        'user_password': 'old-password',
        'is_logged_in': false,
      });

      final result = await LocalAuthService.instance.login(
        email: 'student@example.com',
        password: 'old-password',
      );

      final prefs = await SharedPreferences.getInstance();
      expect(result, LoginResult.success);
      expect(prefs.getString('user_password'), isNull);
      expect(prefs.getString('user_password_hash'), isNotEmpty);
      expect(prefs.getString('user_password_salt'), isNotEmpty);
    },
  );
}
