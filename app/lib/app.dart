import 'package:agon/api/http/api_http_client.dart';
import 'package:agon/core/auth/auth_session.dart';
import 'package:agon/core/locale_utils.dart';
import 'package:agon/core/toast/toastification_margin.dart';
import 'package:agon/features/auth/login_screen.dart';
import 'package:agon/features/home/home_screen.dart';
import 'package:agon/l10n/app_localizations.dart';
import 'package:agon/theme/agon_theme.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

class AgonApp extends StatefulWidget {
  const AgonApp({super.key, this.auth, this.loginBuilder});

  final AuthSession? auth;
  final Widget Function(AuthSession auth)? loginBuilder;

  @override
  State<AgonApp> createState() => _AgonAppState();
}

class _AgonAppState extends State<AgonApp> {
  late final AuthSession _auth;

  @override
  void initState() {
    super.initState();
    _auth = widget.auth ?? AuthSession();
    setApiHttpClientAuthSession(_auth);
    _auth.addListener(_onAuthChanged);
    if (!_auth.hydrated) _auth.hydrate();
  }

  void _onAuthChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _auth.removeListener(_onAuthChanged);
    super.dispose();
  }

  Widget _home() {
    if (!_auth.hydrated) return const _BootstrapScreen();
    if (_auth.isLoggedIn) return HomeScreen(auth: _auth);
    return widget.loginBuilder?.call(_auth) ?? LoginScreen(auth: _auth);
  }

  @override
  Widget build(BuildContext context) {
    return ToastificationWrapper(
      config: agonToastificationConfig(),
      child: MaterialApp(
        onGenerateTitle: (ctx) => AppLocalizations.of(ctx).appTitle,
        debugShowCheckedModeBanner: false,
        theme: AgonTheme.light(),
        darkTheme: AgonTheme.dark(),
        locale: const Locale('pt'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        localeResolutionCallback: resolveSupportedLocale,
        home: _home(),
      ),
    );
  }
}

class _BootstrapScreen extends StatelessWidget {
  const _BootstrapScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
