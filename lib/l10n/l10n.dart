import 'package:flutter/widgets.dart';
import 'package:practica_10/l10n/gen/app_localizations.dart';

export 'package:practica_10/l10n/gen/app_localizations.dart';

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
