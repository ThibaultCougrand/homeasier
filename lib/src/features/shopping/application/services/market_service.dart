import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'market_service.g.dart';

class MarketService {
  MarketService(this.ref);

  final Ref ref;

  
}

@riverpod
MarketService marketService(Ref ref) {
  return MarketService(ref);
}
