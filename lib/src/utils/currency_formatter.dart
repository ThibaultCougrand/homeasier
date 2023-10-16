import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'currency_formatter.g.dart';

@riverpod
NumberFormat currencyFormatter(CurrencyFormatterRef ref) {
  // TODO : à changer lors de l'internationalisation
  return NumberFormat.simpleCurrency(locale: "fr_FR");
}
