/// Interface des Exceptions de l'application
abstract class IAppException implements Exception {
  String get message;

  @override
  String toString() => message;
}
