import 'package:agon/api/auth/auth_models.dart';
import 'package:agon/app.dart';
import 'package:agon/core/auth/auth_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('sem sessão abre o login', (tester) async {
    final auth = AuthSession();
    await tester.pumpWidget(
      AgonApp(
        auth: auth,
        loginBuilder: (_) => const Text('login-stub'),
      ),
    );
    await tester.pumpAndSettle();
    expect(auth.hydrated, isTrue);
    expect(find.text('login-stub'), findsOneWidget);
  });

  testWidgets('com sessão abre Meus treinos', (tester) async {
    final auth = AuthSession();
    await tester.runAsync(
      () => auth.persistLogin(
        const LoginResponseData(
          accessToken: 'eyJ.a.b',
          refreshToken: 'r',
          sessionId: 's',
        ),
      ),
    );
    await tester.pumpWidget(AgonApp(auth: auth));
    await tester.pumpAndSettle();
    expect(find.text('Meus treinos'), findsOneWidget);
  });
}
