import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../l10n/app_localizations.dart';
import '../l10n/l10n.dart';
import 'app_cubit.dart';
import 'binding/app_bindings.dart';
import 'config/app_config.dart';
import 'routes/app_router.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({
    super.key,
    this.invertOversizedImages = false,
    this.showMaterialGrid = false,
    this.showPerformanceOverlay = false,
  });

  final bool invertOversizedImages;
  final bool showMaterialGrid;
  final bool showPerformanceOverlay;

  @override
  Widget build(BuildContext context) {
    //= Permet d'inverser les images qui causent des problèmes d'affichage (performance)
    debugInvertOversizedImages = invertOversizedImages;

    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      child: BlocProvider<AppCubit>(
        create: (context) => sl<AppCubit>(),
        child: BlocBuilder<AppCubit, AppConfig>(
          builder: (context, appConfig) {
            return MaterialApp.router(
              //$ Configuration du debug
              debugShowMaterialGrid: showMaterialGrid,
              showPerformanceOverlay: showPerformanceOverlay,

              //$ Configuration du router
              routerConfig: AppRouter.router,

              //$ Gestion des thèmes
              theme: ThemeData.light(),
              darkTheme: ThemeData.dark(),
              themeMode: appConfig.themeMode,

              //$ Configuration des localisations
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              locale: appConfig.locale,
            );
          },
        ),
      ),
    );
  }
}
