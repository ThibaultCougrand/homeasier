import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';
import 'package:homeasier/firebase_options.dart';
import 'package:homeasier/src/infrastructure/local_db/i_local_db.dart';
import 'package:homeasier/src/infrastructure/local_db/sembast/my_sembast.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'src/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  ///* Initialisation de Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  ///* Permet d'enlever le '#' dans les URL version web
  usePathUrlStrategy();

  ///* Permet de changer l'URL quand on utilise des push / pushNamed
  GoRouter.optionURLReflectsImperativeAPIs = true;

  ///* Initialisation de la région pour INTL
  initializeDateFormatting('fr_FR', null);
  Intl.defaultLocale = "fr_FR";

  ///* Initialisation des dépendances (infrastructure)
  final ILocalDb localDb = await MySembast.initDb();

  ///* Implémente les provider initialisés au lancement
  final container = ProviderContainer(
    overrides: [
      localDbProvider.overrideWithValue(localDb),
    ],
  );

  ///* Initialise la lecture des providers
  container.read(localDbProvider);

  runApp(UncontrolledProviderScope(
    container: container,
    child: const MyApp(),
  ));
}
