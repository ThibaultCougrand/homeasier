abstract class AppException implements Exception {
  String get message;

  @override
  String toString() => message;
}
