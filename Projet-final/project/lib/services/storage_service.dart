import 'package:flutter/foundation.dart';

class StorageService extends ChangeNotifier {
  bool isDarkMode = false;

  Future<void> init() async {
    notifyListeners();
  }

  Future<void> toggleDarkMode(bool value) async {
    isDarkMode = value;
    notifyListeners();
  }
}