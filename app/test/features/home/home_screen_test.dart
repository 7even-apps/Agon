import 'package:agon/api/auth/auth_models.dart';
import 'package:agon/core/auth/auth_session.dart';
import 'package:agon/features/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/app_wrapper.dart';

void main() {
  testWidgets('mostra a biblioteca vazia e sai pelo menu', (tester) async {
    await dotenv.load(fileName: 'assets/env/env.example');
    dotenv.env['EMET_API_URL'] = 'http://127.0.0.1:9';
    final auth = AuthSession();
    await tester.runAsync(
      () => auth.persistLogin(
        const LoginResponseData(
          accessToken: 'no-dot-token',
          refreshToken: 'r',
          sessionId: 's',
        ),
      ),
    );
    await tester.pumpWidget(wrapForTest(HomeScreen(auth: auth)));
    expect(find.text('Meus treinos'), findsOneWidget);
    expect(find.text('Nenhum treino por aqui ainda'), findsOneWidget);

    await tester.tap(find.byKey(const Key('home-menu')));
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const Key('home-sign-out')));
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pumpAndSettle();
    expect(auth.isLoggedIn, isFalse);
  });
}
