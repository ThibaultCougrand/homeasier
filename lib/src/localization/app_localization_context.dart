import 'package:flutter/widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

extension LocalizedBuildContext on BuildContext {
  /// Extension de context pour facilité l'appel d'une traducrtion
  AppLocalizations get loc => AppLocalizations.of(this);
}