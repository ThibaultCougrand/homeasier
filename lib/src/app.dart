import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/localization/app_localization_context.dart';
import 'package:homeasier/src/utils/tools_fonctions.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return GestureDetector(
      ///* Pour sortir des champs de textes en cliquant sur le fond de l'app
      onTap: () => unfocusKeyboard(context),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: kDebugMode ? true : false,
        routerConfig: router.getRouter(),
        restorationScopeId: 'app',
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        onGenerateTitle: (BuildContext context) => context.loc.appTitle,
        theme: ThemeData(
          useMaterial3: true,
          //primarySwatch: Colors.grey,
          // appBarTheme: const AppBarTheme(
          //   backgroundColor: Colors.black87,
          //   foregroundColor: Colors.white,
          //   elevation: 0,
          // ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white, // background (button) color
              foregroundColor: AppColors.home, // foreground (text) color
            ),
          ),
        ),
      ),
    );
  }
}
