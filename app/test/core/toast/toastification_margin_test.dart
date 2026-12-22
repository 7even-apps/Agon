import 'package:agon/core/toast/toastification_margin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('agonToastificationMargin top alignment uses top padding', (
    tester,
  ) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery(
          data: const MediaQueryData(padding: EdgeInsets.all(20)),
          child: Builder(
            builder: (c) {
              ctx = c;
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
    final m = agonToastificationMargin(ctx, Alignment.topCenter);
    expect(m.top, 28);
  });

  testWidgets(
    'agonToastificationMargin bottom alignment uses bottom padding',
    (tester) async {
      late BuildContext ctx;
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(padding: EdgeInsets.only(bottom: 10)),
            child: Builder(
              builder: (c) {
                ctx = c;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );
      final m = agonToastificationMargin(ctx, Alignment.bottomCenter);
      expect(m.bottom, 22);
    },
  );

  testWidgets('agonToastificationMargin center uses horizontal symmetric', (
    tester,
  ) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Builder(
          builder: (c) {
            ctx = c;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    final m = agonToastificationMargin(ctx, Alignment.center);
    expect(m, const EdgeInsets.symmetric(horizontal: 12));
  });
}
