import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/health_metric.dart';
import '../models/article.dart';
import '../models/chat_message.dart';
import '../models/user_profile.dart';
class StorageService extends ChangeNotifier {
  static const String _keyProfile = "vita_profile";
  UserProfile profile =UserProfile();

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final profileStr = prefs.getString(_keyProfile);
    if (profileStr != null) {
      profile = UserProfile.fromJson(jsonDecode(profileStr));
    }
    notifyListeners();
  }
  Future<void> updateProfile(UserProfile updated) async {
    profile = updated;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyProfile, jsonEncode(profile.toJson()));
    notifyListeners();
  }

  Future<void> toggleDarkMode(bool value) async {
    profile.isDarkMode = value;
    await updateProfile(profile);
  }
  Future<void> addWater(double liters) async {
    profile.currentWaterLiters = double.parse(
      (profile.currentWaterLiters + liters).clamp(0.0, 10.0).toStringAsFixed(2),
    );
    await updateProfile(profile);
  }

  Future<void> addSteps(int steps) async {
    profile.currentSteps = (profile.currentSteps + steps).clamp(0, 100000);
    await updateProfile(profile);
  }
}
