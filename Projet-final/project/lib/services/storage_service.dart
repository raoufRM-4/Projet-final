import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/health_metric.dart';
import '../models/article.dart';
import '../models/chat_message.dart';
import '../models/user_profile.dart';

class StorageService extends ChangeNotifier {
  static const String _keyProfile = "vita_profile";
  static const String _keyArticles = "vita_articles";
  UserProfile profile =UserProfile();
  List<Article> articles = [];

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final profileStr = prefs.getString(_keyProfile);
    if (profileStr != null) {
      profile = UserProfile.fromJson(jsonDecode(profileStr));
    }
    final articlesStr = prefs.getString(_keyArticles);
    if (articlesStr != null) {
      final decoded = jsonDecode(articlesStr) as List;
      articles = decoded.map((e) => Article.fromJson(e)).toList();
    } else {
      articles = _defaultArticles();
      await _saveArticles();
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

Future<void> toggleArticleLike(String id) async {
    final index = articles.indexWhere((a) => a.id == id);
    if (index != -1) {
      articles[index].isLiked = !articles[index].isLiked;
      await _saveArticles();
      notifyListeners();
    }
  }
  Future<void> _saveArticles() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyArticles, jsonEncode(articles.map((e) => e.toJson()).toList()));
  }
  List<Article> _defaultArticles() => [
        Article(
          id: 'a1',
          title: '5 astuces pour mieux dormir',
          category: 'Sommeil',
          readTimeMinutes: 5,
          iconEmoji: '🌙',
          paragraphs: [
            'Un bon sommeil commence bien avant le coucher. Garder des horaires réguliers, même le week-end, aide votre corps à régler son horloge interne.',
            'Évitez les écrans au moins une heure avant de dormir : la lumière bleue retarde la production de mélatonine, l\'hormone qui favorise l\'endormissement.',
            'Gardez votre chambre fraîche, sombre et silencieuse. Une température autour de 18 °C est idéale pour un sommeil profond et réparateur.',
          ],
        ),
        Article(
          id: 'a2',
          title: 'Gérer son stress au quotidien',
          category: 'Stress',
          readTimeMinutes: 4,
          iconEmoji: '🧘',
          paragraphs: [
            'La respiration profonde permet de calmer le système nerveux en moins de deux minutes. Essayez la cohérence cardiaque : inspirez 5 secondes, expirez 5 secondes.',
            'Accordez-vous de vraies pauses sans téléphone durant la journée pour relâcher la pression mentale.',
          ],
        ),
        Article(
          id: 'a3',
          title: 'Hydratation : combien boire par jour ?',
          category: 'Nutrition',
          readTimeMinutes: 3,
          iconEmoji: '💧',
          paragraphs: [
            'Un verre d\'eau dès le réveil aide à relancer le métabolisme et à bien démarrer la journée.',
            'En moyenne, viser entre 1,5 L et 2 L d\'eau par jour permet de maintenir une bonne concentration et d\'éviter la fatigue.',
          ],
        ),
        Article(
          id: 'a4',
          title: 'Marcher 30 minutes : les bienfaits',
          category: 'Sport',
          readTimeMinutes: 6,
          iconEmoji: '🚶',
          paragraphs: [
            'Marcher 30 minutes par jour renforce le cœur, améliore l\'humeur grâce aux endorphines et aide à stabiliser le poids.',
            'Privilégiez les escaliers et les petits trajets à pied pour atteindre facilement vos 10 000 pas quotidiens.',
          ],
        ),
      ];
}