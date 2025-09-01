import "package:connectivity_plus/connectivity_plus.dart";
import "package:generic_requester/generic_requester.dart";
import "package:product_project/app/app_cubit.dart";
import "package:product_project/app/binding/app_bindings.dart";
import "package:product_project/core/managers/connectivity_manager.dart";

import "../../test/tools/exports.dart";
import "mock/mocks.dart";

/// Bindings de test pour l'application
/// Enregistre les mocks des dépendances globales nécessaires aux tests
abstract class TestAppBindings {
  /// Enregistrer tous les bindings de test
  static Future<void> all() async {
    await _asynchronous();
    _synchronous();
  }

  //& Bindings asynchrones (pour les futures dépendances)
  static Future<void> _asynchronous() async {}

  //= Bindings synchrones (dépendances immédiates)
  static void _synchronous() {
    sl.registerLazySingleton<Dio>(() => MockDio());
    sl.registerLazySingleton<Connectivity>(() => MockConnectivity());
    sl.registerLazySingleton<ConnectivityManager>(
      () => MockConnectivityManager(connectivity: sl()),
    );
    sl.registerLazySingleton<AppCubit>(() => MockAppCubit());
  }
}
