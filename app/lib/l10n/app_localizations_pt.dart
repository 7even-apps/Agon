// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Agon';

  @override
  String get appTagline => 'Seu treino, num só lugar.';

  @override
  String get loginIntro =>
      'Importe qualquer ficha de musculação, em PDF, foto ou texto, e siga o treino no celular.';

  @override
  String get loginWithGoogle => 'Entrar com Google';

  @override
  String get loginWithApple => 'Entrar com Apple';

  @override
  String get loginErrorGeneric =>
      'Não foi possível entrar agora. Tente de novo.';

  @override
  String get loginGoogleNotConfigured =>
      'O login com Google ainda não foi configurado neste build.';

  @override
  String get loginTerms =>
      'Ao entrar, você concorda com os termos de uso e a política de privacidade do Agon.';

  @override
  String get homeTitle => 'Meus treinos';

  @override
  String get homeEmptyTitle => 'Nenhum treino por aqui ainda';

  @override
  String get homeEmptyBody =>
      'Em breve você vai importar a sua ficha, e o Agon vai deixá-la pronta para seguir entre uma série e outra.';

  @override
  String get homeMenu => 'Menu';

  @override
  String get signOut => 'Sair';
}
