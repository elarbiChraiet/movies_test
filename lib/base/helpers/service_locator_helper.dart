import '../../app/binding/app_bindings.dart';

abstract class ServiceLocatorHelper {
  static void registerFactory<T extends Object>(T Function() factory) {
    if (sl.isRegistered<T>()) sl.unregister<T>();

    sl.registerFactory<T>(factory);
  }

  static void registerSingleton<T extends Object>(T instance) {
    if (sl.isRegistered<T>()) return;

    sl.registerSingleton<T>(instance);
  }

  static void registerLazySingleton<T extends Object>(T Function() factory) {
    if (sl.isRegistered<T>()) return;

    sl.registerLazySingleton<T>(factory);
  }
}
