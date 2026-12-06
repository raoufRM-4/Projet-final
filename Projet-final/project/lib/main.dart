import 'package:flutter/material.dart';
import 'services/storage_service.dart';
import 'widgets/app_colors.dart';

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
          home: const Scaffold(
            body: Center(child: Text('Initialisation Vita')),
          ),
        );
      },
    );
  }
}
