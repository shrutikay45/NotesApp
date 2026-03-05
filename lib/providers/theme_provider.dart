// import 'package:flutter/material.dart';
//
// class ThemeProvider extends ChangeNotifier {
//
//   bool _isDark = false;
//
//   /// read-only access
//   bool get isDark => _isDark;
//
//   /// returns Light or Dark theme
//   ThemeMode get themeMode =>
//       _isDark ? ThemeMode.dark : ThemeMode.light;
//
//   /// switch theme
//   void toggleTheme() {
//     _isDark = !_isDark;
//     notifyListeners();
//   }
// }