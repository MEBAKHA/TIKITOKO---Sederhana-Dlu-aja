import 'package:flutter/material.dart';
import 'login_screen.dart';

void main() {
  runApp(const TikiTokoApp());
}

class TikiTokoApp extends StatefulWidget {
  const TikiTokoApp({super.key});

  @override
  State<TikiTokoApp> createState() => _TikiTokoAppState();
}

class _TikiTokoAppState extends State<TikiTokoApp> {
  // State global untuk Mode Gelap / Terang
  bool _isDarkMode = false;

  // State global untuk Bahasa ('id' = Bahasa Indonesia, 'en' = English)
  String _currentLanguage = 'id';

  // Fungsi untuk mengubah tema
  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  // Fungsi untuk mengubah bahasa
  void _toggleLanguage() {
    setState(() {
      _currentLanguage = (_currentLanguage == 'id') ? 'en' : 'id';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TIKITOKO',
      debugShowCheckedModeBanner: false,
      
      // Pengaturan Tema Terang (Light Theme)
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4F46E5), // Indigoid modern
          brightness: Brightness.light,
          primary: const Color(0xFF4F46E5),
          secondary: const Color(0xFF10B981), // Emerald Accent
        ),
        // Tipografi berukuran besar agar mudah dibaca lansia
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Color(0xFF1E293B)),
          bodyLarge: TextStyle(fontSize: 18, color: Color(0xFF334155)),
          bodyMedium: TextStyle(fontSize: 16, color: Color(0xFF475569)),
        ),
      ),

      // Pengaturan Tema Gelap (Dark Theme)
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.dark,
          primary: const Color(0xFF818CF8),
          secondary: const Color(0xFF34D399),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
          bodyLarge: TextStyle(fontSize: 18, color: Color(0xFFE2E8F0)),
          bodyMedium: TextStyle(fontSize: 16, color: Color(0xFFCBD5E1)),
        ),
      ),

      // Menentukan tema aktif
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // Halaman awal adalah LoginScreen dengan passing parameter pengubah tema/bahasa
      home: LoginScreen(
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
        currentLanguage: _currentLanguage,
        onToggleLanguage: _toggleLanguage,
      ),
    );
  }
}