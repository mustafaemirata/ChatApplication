import 'package:flutter/material.dart';
import 'package:message/theme/dark_mode.dart';
import 'package:message/theme/light_mode.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData _themeData = lightTheme;

  ThemeData get themeData => _themeData;

  bool get isDarkMode => _themeData == darkMode;

  set themeData(ThemeData themeData) {
    _themeData = themeData;
    notifyListeners();
  }

  void toggleTheme() {
    if (_themeData == lightTheme) {
      themeData = darkMode;
    } else {
      themeData = lightTheme;
    }
  }
}
