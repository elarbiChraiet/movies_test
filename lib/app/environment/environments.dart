import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Environments { dev, preprod, prod }

class Environment {
  final Environments environment;

  final String baseUrl;

  final int connectTimeout;

  final int sendTimeout;

  final int receiveTimeout;

  const Environment({
    required this.environment,
    required this.baseUrl,
    required this.connectTimeout,
    required this.sendTimeout,
    required this.receiveTimeout,
  });
}

class EnvironmentConfig {
  static const String assetsPath = 'assets';

  static Future<Environment> load(Environments environment) async {
    final envFile = switch (environment) {
      Environments.dev => '$assetsPath/.env.dev',
      Environments.preprod => '$assetsPath/.env.preprod',
      Environments.prod => '$assetsPath/.env.prod',
    };

    try {
      await dotenv.load(fileName: envFile);

      return Environment(
        environment: environment,
        baseUrl: dotenv.env['BASE_URL'] ?? '',
        connectTimeout: 20000,
        sendTimeout: 30000,
        receiveTimeout: 25000,
      );
    } catch (e) {
      throw Exception('Error loading environment: $e');
    }
  }
}
