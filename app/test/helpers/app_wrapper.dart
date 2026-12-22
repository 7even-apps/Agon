import 'package:agon/l10n/app_localizations.dart';
import 'package:agon/theme/agon_theme.dart';
import 'package:flutter/material.dart';

Widget wrapForTest(Widget child, {ThemeData? theme}) => MaterialApp(
  theme: theme ?? AgonTheme.light(),
  locale: const Locale('pt'),
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: child,
);
