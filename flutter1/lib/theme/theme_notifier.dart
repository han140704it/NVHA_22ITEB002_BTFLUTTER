import 'package:flutter/material.dart';

class ThemeNotifier with ChangeNotifier {
  ThemeData _currentTheme = ThemeData.light();

  ThemeData get currentTheme => _currentTheme;
  void toggleTheme() {
    if (_currentTheme.brightness == Brightness.light) {
      _currentTheme = ThemeData.dark().copyWith(
        primaryColor: Colors.blueGrey[900],
        scaffoldBackgroundColor: Colors.grey[900],
        cardColor: Colors.grey[850],
      );
    } else {
      _currentTheme = ThemeData.light().copyWith(
        primaryColor: Colors.blue,
      );
    }
    notifyListeners();
  }
}