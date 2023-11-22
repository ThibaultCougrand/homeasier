import 'package:flutter/widgets.dart';

/// Méthode pour retirer le curseur d'un champ de text lors d'une action
void unfocusKeyboard(BuildContext context) {
  FocusScopeNode currentFocus = FocusScope.of(context);
  if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
    FocusManager.instance.primaryFocus!.unfocus();
  }
}

/// Méthode pour lancer une action après le chargement d'un widget pour éviter
/// des erreurs d'execution de code lors du chargement des widgets
void actionAfterBuild(void Function(Duration) action) {
  WidgetsBinding.instance.addPostFrameCallback(action);
}