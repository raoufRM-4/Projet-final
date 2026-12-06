import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'widgets/app_colors.dart';
import 'widgets/custom_bottom_nav.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/add_metric_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/profile_screen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storage = StorageService();
  await storage.init();
  runApp(VitaApp(storage: storage));
}

class VitaApp extends StatelessWidget {
  final StorageService storage;

  const VitaApp({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
return ListenableBuilder(
      listenable: storage,
      builder: (context, _) {
        return MaterialApp(
          title: 'Vita',
          debugShowCheckedModeBanner: false,
          themeMode: storage.profile.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            scaffoldBackgroundColor: AppColors.backgroundLight,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              primary: AppColors.primary,
            ),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            scaffoldBackgroundColor: AppColors.backgroundDark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              primary: AppColors.primary,
              brightness: Brightness.dark,
            ),
          ),
          home: MainShell(storage:storage),
        );
      },
    );
  }
}
class MainShell extends StatefulWidget {
  final StorageService storage;

  const MainShell({super.key, required this.storage});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final placeholders = [
      HomeScreen(
        storage: widget.storage,
        onReadTipPressed: () => setState(() => _currentIndex = 1),
      ),
      SearchScreen(storage: widget.storage),
      ChatScreen(storage: widget.storage),
      ProfileScreen(storage: widget.storage),
      const Center(child: Text('Écran Accueil')),
      const Center(child: Text('Écran Recherche')),
      const Center(child: Text('Écran Chat')),
      const Center(child: Text('Écran Profil')),
    ];

    return Scaffold(
      body: SafeArea(child: placeholders[_currentIndex]),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTabSelected: (index) => setState(() => _currentIndex = index),
        onAddPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => AddMetricScreen(storage: widget.storage),
            ),
          );
        },
      ),
    );
  }
}
