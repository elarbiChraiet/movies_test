import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart' show WidgetsFlutterBinding;
import 'package:generic_requester/generic_requester.dart';
import 'package:get_it/get_it.dart';
import 'package:product_project/app/app_cubit.dart';

import '../../core/managers/connectivity_manager.dart';

final GetIt sl = GetIt.instance;

abstract class AppBindings {
  static Future<void> all() async {
    //+ Flutter bindings
    WidgetsFlutterBinding.ensureInitialized();

    //& Asynchronous bindings
    await _AppBindings._asynchronous();

    //= Synchronous bindings
    _AppBindings._synchronous();
  }
}

extension _AppBindings on AppBindings {
  //& Asynchronous bindings
  static Future<void> _asynchronous() async {}

  //= Synchronous bindings
  static void _synchronous() {
    sl.registerLazySingleton(() => Dio());
    sl.registerLazySingleton(() => Connectivity());
    sl.registerLazySingleton(() => ConnectivityManager(connectivity: sl()));
    sl.registerLazySingleton<AppCubit>(() => AppCubit());
  }
}
