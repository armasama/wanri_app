// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class ThemeProvider extends ChangeNotifier {
//   ThemeMode _themeMode = ThemeMode.light;

//   ThemeProvider() {
//     _loadTheme();
//   }

//   ThemeMode get themeMode => _themeMode;

//   void toggleTheme() async {
//     _themeMode =
//         _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
//     notifyListeners();
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('isDarkMode', _themeMode == ThemeMode.dark);
//   }

//   Future<void> _loadTheme() async {
//     final prefs = await SharedPreferences.getInstance();
//     _themeMode =
//         prefs.getBool('isDarkMode') == true ? ThemeMode.dark : ThemeMode.light;
//     notifyListeners();
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wanriteyo/screens/constants.dart';

class ThemeProvider extends ChangeNotifier {
  // ============================================================
  // VARIABLES
  // ============================================================
  ThemeMode _themeMode = ThemeMode.light;
  static const String _themeKey = 'isDarkMode';

  // ============================================================
  // CONSTRUCTEUR
  // ============================================================
  ThemeProvider() {
    _loadTheme();
  }

  // ============================================================
  // GETTERS
  // ============================================================
  ThemeMode get themeMode => _themeMode;
  
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  
  bool get isLightMode => _themeMode == ThemeMode.light;

  // ============================================================
  // THÈMES PERSONNALISÉS
  // ============================================================
  
  /// 🔹 Thème clair
  ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: Colors.white,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      color: Colors.white,
      iconTheme: IconThemeData(color: primaryColor),
      titleTextStyle: TextStyle(
        color: primaryColor,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade100,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    // 🔹 CORRECTION : CardTheme → CardThemeData
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
    fontFamily: 'Poppins',
  );

  /// 🔹 Thème sombre
  ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    primaryColor: primaryColor,
    scaffoldBackgroundColor: Colors.black,
    colorScheme: const ColorScheme.dark(
      primary: primaryColor,
      secondary: secondaryColor,
      surface: Color(0xFF1E1E1E),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
      color: Colors.black,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey.shade800,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide.none,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    // 🔹 CORRECTION : CardTheme → CardThemeData
    cardTheme: CardThemeData(
      color: const Color(0xFF1E1E1E),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
    ),
    fontFamily: 'Poppins',
  );

  // ============================================================
  // MÉTHODES
  // ============================================================

  /// 🔹 Basculer entre les thèmes
  Future<void> toggleTheme() async {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    _updateStatusBar(); // 🔹 Mettre à jour la barre d'état
    notifyListeners();
    await _saveTheme();
  }

  void _updateStatusBar() {
    SystemChrome.setSystemUIOverlayStyle(
      isDarkMode
          ? const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            )
          : const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
    );
  }
  // Dans _loadTheme, après avoir chargé le thème
  Future<void> _loadTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isDark = prefs.getBool(_themeKey) ?? false;
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
      _updateStatusBar(); // 🔹 Appliquer immédiatement
    } catch (_) {
      _themeMode = ThemeMode.light;
    }
    notifyListeners();
  }

  /// 🔹 Définir un thème spécifique
  Future<void> setTheme(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _saveTheme();
  }

  /// 🔹 Passer en mode clair
  Future<void> setLightMode() async {
    if (isLightMode) return;
    _themeMode = ThemeMode.light;
    notifyListeners();
    await _saveTheme();
  }

  /// 🔹 Passer en mode sombre
  Future<void> setDarkMode() async {
    if (isDarkMode) return;
    _themeMode = ThemeMode.dark;
    notifyListeners();
    await _saveTheme();
  }

  // ============================================================
  // PRIVÉ
  // ============================================================

  /// 🔹 Sauvegarder le thème dans SharedPreferences
  Future<void> _saveTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_themeKey, isDarkMode);
    } catch (_) {}
  }
}