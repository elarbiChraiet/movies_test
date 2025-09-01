class ServerException implements Exception {
  final dynamic error;
  ServerException(this.error);
}

class DatabaseException implements Exception {}

class SharedPreferencesException implements Exception {}

class ConnectionException implements Exception {}

class CacheException implements Exception {}
