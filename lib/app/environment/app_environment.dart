import 'environments.dart';

export 'environments.dart';

abstract class AppEnvironment {
  static late final Environment _current;

  /// Accès à l'environnement courant
  static Environment get current => _current;

  /// Initialise l'environnement
  static Future<void> initialize(Environments environment) async {
    _current = await EnvironmentConfig.load(environment);
  }
}
