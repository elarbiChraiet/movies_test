import 'package:product_project/base/screens/exports.dart';

@protected
typedef MockedAppWidget = ScreenUtilInit;

MockedAppWidget createMockAppWidget({Widget? home}) => ScreenUtilInit(
  designSize: const Size(390, 844),
  minTextAdapt: true,
  splitScreenMode: true,
  child: MaterialApp(home: home),
);
