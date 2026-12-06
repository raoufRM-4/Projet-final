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
  static const String _keyMetrics = "vita_metrics";
  static const String _keyMessages = "vita_messages";
  UserProfile profile =UserProfile();
  List<Article> articles = [];
  List<HealthMetric> metrics = [];
  List<ChatMessage> messages = [];
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final profileStr = prefs.getString(_keyProfile);
    if (profileStr != null) {
      profile = UserProfile.fromJson(jsonDecode(profileStr));
    }
    final metricsStr = prefs.getString(_keyMetrics);
    if (metricsStr != null) {
      final decoded = jsonDecode(metricsStr) as List;
      metrics = decoded.map((e) => HealthMetric.fromJson(e)).toList();
    } else {
      final now = DateTime.now();
      metrics = [
        HealthMetric(id: '1', type: 'Poids', value: 72.1, date: now.subtract(const Duration(days: 6)), note: 'Début de semaine'),
        HealthMetric(id: '2', type: 'Poids', value: 71.6, date: now.subtract(const Duration(days: 5))),
        HealthMetric(id: '3', type: 'Poids', value: 71.4, date: now.subtract(const Duration(days: 4))),
        HealthMetric(id: '4', type: 'Poids', value: 71.0, date: now.subtract(const Duration(days: 3))),
        HealthMetric(id: '5', type: 'Poids', value: 70.9, date: now.subtract(const Duration(days: 2))),
        HealthMetric(id: '6', type: 'Poids', value: 70.7, date: now.subtract(const Duration(days: 1))),
        HealthMetric(id: '7', type: 'Poids', value: 70.5, date: now, note: 'Après le sport'),
        HealthMetric(id: '8', type: 'Tension', value: 118, date: now.subtract(const Duration(days: 2)), note: 'Repos'),
        HealthMetric(id: '9', type: 'Tension', value: 120, date: now),
        HealthMetric(id: '10', type: 'Glycémie', value: 0.95, date: now.subtract(const Duration(days: 1)), note: 'À jeun'),
        HealthMetric(id: '11', type: 'Glycémie', value: 0.92, date: now),
      ];
      await _saveMetrics();
    }
    final articlesStr = prefs.getString(_keyArticles);
    if (articlesStr != null) {
      final decoded = jsonDecode(articlesStr) as List;
      articles = decoded.map((e) => Article.fromJson(e)).toList();
    } else {
      articles = _defaultArticles();
      await _saveArticles();
    }
    final messagesStr = prefs.getString(_keyMessages);
    if (messagesStr != null) {
      final decoded = jsonDecode(messagesStr) as List;
      messages = decoded.map((e) => ChatMessage.fromJson(e)).toList();
    } else {
      messages = [
        ChatMessage(
          id: 'm1',
          text: 'Bonjour ${profile.name} 👋 Je suis Coach Vita. Comment puis-je vous aider aujourd\'hui ?',
          isUser: false,
          timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        ),
      ];
      await _saveMessages();
    }
    notifyListeners();
  }
  Future<void> addChatMessage(ChatMessage msg) async {
    messages.add(msg);
    await _saveMessages();
    notifyListeners();
  }

  Future<void> clearChat() async {
    messages = [
      ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: 'Bonjour ${profile.name} 👋 Je suis Coach Vita. Comment puis-je vous aider aujourd\'hui ?',
        isUser: false,
        timestamp: DateTime.now(),
      ),
    ];
    await _saveMessages();
    notifyListeners();
  }

  Future<void> _saveMessages() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyMessages, jsonEncode(messages.map((e) => e.toJson()).toList()));
  }
  
  Future<void> addMetric(HealthMetric metric) async {
    metrics.add(metric);
    await _saveMetrics();
    notifyListeners();
  }
  Future<void> updateMetric(HealthMetric updated) async {
    final index = metrics.indexWhere((m) => m.id == updated.id);
    if (index != -1) {
      metrics[index] = updated;
      await _saveMetrics();
      notifyListeners();
    }
  }
  Future<void> deleteMetric(String id) async {
    metrics.removeWhere((m) => m.id == id);
    await _saveMetrics();
    notifyListeners();
  }
  Future<void> _saveMetrics() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyMetrics, jsonEncode(metrics.map((e) => e.toJson()).toList()));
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