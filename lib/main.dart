import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/app_theme.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set system UI overlay style for immersive experience
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF061840),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const EduVitaApp());
}

/// EDU-VITA - Automatic Attendance System for Schools
/// 
/// A professional, modern mobile application for managing student attendance
/// digitally, designed for offline-friendly rural school usage.
/// 
/// Technologies: Flutter, Dart, Offline storage
/// Future scope: AI-based attendance & analytics
class EduVitaApp extends StatelessWidget {
  const EduVitaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EDU-VITA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
