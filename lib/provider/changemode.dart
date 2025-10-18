import 'package:flutter/material.dart';

class Changemode extends ChangeNotifier {
  bool isDark = true;
  void changeMode() {
    isDark = !isDark;
    notifyListeners();
  }
}
