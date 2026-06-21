import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'theme/theme_controller.dart';
import 'package:device_preview/device_preview.dart';

void main() => runApp(
      DevicePreview(
          enabled: !kReleaseMode,
          builder: (context) => const FlashcardQuizApp()),
    );

class FlashcardQuizApp extends StatefulWidget {
  const FlashcardQuizApp({super.key});

  @override
  State<FlashcardQuizApp> createState() => _FlashcardQuizAppState();
}

class _FlashcardQuizAppState extends State<FlashcardQuizApp> {
  final ThemeController _themeController = ThemeController.instance;

  @override
  void initState() {
    super.initState();
    _themeController.init();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _themeController,
      builder: (context, _) {
        return MaterialApp(
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          title: 'Flashcard Quiz',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _themeController.themeMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}
