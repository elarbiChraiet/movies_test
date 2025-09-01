import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app/app_widget.dart';
import 'app/binding/app_bindings.dart';
import 'app/environment/app_environment.dart';
import 'core/api/config/requester_config.dart';

void main() => runZonedGuarded(_application, _recordError);

void _application() async {
  // Initialize environment first
  await AppEnvironment.initialize(Environments.dev);

  await AppBindings.all();

  RequesterConfig.configure();

  runApp(
    const AppWidget(
      showMaterialGrid: false,
      invertOversizedImages: false,
      showPerformanceOverlay: false,
    ),
  );
}

void _recordError(Object e, StackTrace s) {
  if (kDebugMode) {
    debugPrint('Error: $e');
    debugPrint('StackTrace: $s');
  }
}
