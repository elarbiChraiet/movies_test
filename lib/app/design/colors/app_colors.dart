import 'package:flutter/material.dart';

abstract class AppColors {
  // ===== COULEURS TRANSPARENTES =====
  static const Color transparent = Colors.transparent;

  /// light
  static const Color backgroundLight = Color(0xffffffff);
  static const Color onBackgroundLight = Color(0xff121212);
  static const Color primaryLight = Color(0xff7050d9);
  static const Color onPrimaryLight = Color(0xffffffff);
  static const Color secondaryLight = Color(0xff8768DD);
  static const Color onSecondaryLight = Color.fromARGB(255, 71, 79, 84);
  static const Color borderLight = Color(0xff5F44B9);
  static const Color errorLight = Colors.redAccent;
  static const Color onErrorLight = Color(0xffffffff);
  static const Color surfaceLight = Color(0xff7050d9);
  static const Color onSurfaceLight = Color(0xffffffff);

  /// dark
  static const Color backgroundDark = Color(0xff121212);
  static const Color onBackgroundDark = Color(0xffffffff);
  static const Color primaryDark = Color(0xff443463);
  static const Color onPrimaryDark = Color(0xffffffff);
  static const Color secondaryDark = Color(0xff774efa);
  static const Color onSecondaryDark = Color(0xffBBB7C6);
  static const Color borderDark = Color(0xff5F44B9);
  static const Color errorDark = Colors.redAccent;
  static const Color onErrorDark = Color(0xffffffff);
  static const Color surfaceDark = Color(0xff7050d9);
  static const Color onSurfaceDark = Color(0xffBBB7C6);
}
