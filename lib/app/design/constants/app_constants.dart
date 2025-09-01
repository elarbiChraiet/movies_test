import 'package:flutter/material.dart';

part 'parts/bars.dart';
part 'parts/buttons.dart';
part 'parts/components.dart';
part 'parts/inputs.dart';
part 'parts/scaffold.dart';

abstract final class AppConstants {
  //$ Default Radius
  static const double defaultRadius = 12;

  //$ Default Elevation
  static const double defaultElevation = 8;

  static const scaffold = _Scaffold();
  static const inputs = _Inputs._();
  static const buttons = _Buttons._();
  static const drawer = _Drawer._();
  static final appBar = _AppBar._();
  static final bottomNavBar = _BottomNavBar._();
  static const cards = _Cards._();
  static const listTiles = _ListTiles._();
  static const progressIndicators = _ProgressIndicators._();
  static final filePicking = _FilePicking._();
}
