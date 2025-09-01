import "package:connectivity_plus/connectivity_plus.dart";
import "package:product_project/app/app_cubit.dart";
import "package:product_project/app/config/app_config.dart";
import "package:product_project/core/api/exports.dart";
import "package:product_project/core/managers/connectivity_manager.dart";
import "package:product_project/l10n/app_localizations.dart";

import "../../../test/tools/exports.dart";

class MockDio extends Mock implements Dio {}

class MockConnectivity extends Mock implements Connectivity {}

class MockConnectivityManager extends Mock implements ConnectivityManager {
  @override
  final Connectivity connectivity;

  MockConnectivityManager({required this.connectivity});
}

class MockAppCubit extends Mock implements AppCubit {
  @override
  Stream<AppConfig> get stream => Stream.value(
    AppConfig(themeMode: ThemeMode.system, locale: AppLocalizations.supportedLocales.last),
  );

  @override
  AppConfig get state =>
      AppConfig(themeMode: ThemeMode.system, locale: AppLocalizations.supportedLocales.last);

  @override
  Future<void> close() async {}
}
