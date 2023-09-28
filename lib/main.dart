import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'src/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  usePathUrlStrategy();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  initializeDateFormatting('fr_FR', null);
  Intl.defaultLocale = "fr_FR";
  runApp(const ProviderScope(child: MyApp()));
}