import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AuraThemeType {
  sunsetGlow,
  midnightLavender,
  oceanicCalm,
  emeraldForest,
}

class AuraTheme {
  final String name;
  final ThemeData themeData;
  final Gradient backgroundGradient;
  final Color accentColor;
  final Color cardColor;
  final Color cardBorderColor;

  const AuraTheme({
    required this.name,
    required this.themeData,
    required this.backgroundGradient,
    required this.accentColor,
    required this.cardColor,
    required this.cardBorderColor,
  });
}

class ThemeProvider extends ChangeNotifier {
  AuraThemeType _currentType = AuraThemeType.midnightLavender;

  AuraThemeType get currentType => _currentType;

  AuraTheme get currentTheme => getTheme(_currentType);

  void setTheme(AuraThemeType type) {
    _currentType = type;
    notifyListeners();
  }

  static AuraTheme getTheme(AuraThemeType type) {
    switch (type) {
      case AuraThemeType.sunsetGlow:
        return AuraTheme(
          name: 'Sunset Glow',
          accentColor: const Color(0xFFFFB300),
          cardColor: const Color(0x221E1B18),
          cardBorderColor: const Color(0x33FFB300),
          backgroundGradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2C0F2B),
              Color(0xFF6B1D2F),
              Color(0xFF9E4B2F),
            ],
          ),
          themeData: _buildBaseTheme(
            brightness: Brightness.dark,
            primaryColor: const Color(0xFF6B1D2F),
            accentColor: const Color(0xFFFFB300),
          ),
        );

      case AuraThemeType.midnightLavender:
        return AuraTheme(
          name: 'Midnight Lavender',
          accentColor: const Color(0xFFEC407A),
          cardColor: const Color(0x20150A21),
          cardBorderColor: const Color(0x33EC407A),
          backgroundGradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F051D),
              Color(0xFF1F0E3D),
              Color(0xFF451952),
            ],
          ),
          themeData: _buildBaseTheme(
            brightness: Brightness.dark,
            primaryColor: const Color(0xFF451952),
            accentColor: const Color(0xFFEC407A),
          ),
        );

      case AuraThemeType.oceanicCalm:
        return AuraTheme(
          name: 'Oceanic Calm',
          accentColor: const Color(0xFF00E5FF),
          cardColor: const Color(0x1F071221),
          cardBorderColor: const Color(0x3300E5FF),
          backgroundGradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF051622),
              Color(0xFF0D2C42),
              Color(0xFF1B4965),
            ],
          ),
          themeData: _buildBaseTheme(
            brightness: Brightness.dark,
            primaryColor: const Color(0xFF0D2C42),
            accentColor: const Color(0xFF00E5FF),
          ),
        );

      case AuraThemeType.emeraldForest:
        return AuraTheme(
          name: 'Emerald Forest',
          accentColor: const Color(0xFF69F0AE),
          cardColor: const Color(0x200B1A12),
          cardBorderColor: const Color(0x3369F0AE),
          backgroundGradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF030D08),
              Color(0xFF0C2417),
              Color(0xFF1D4D32),
            ],
          ),
          themeData: _buildBaseTheme(
            brightness: Brightness.dark,
            primaryColor: const Color(0xFF0C2417),
            accentColor: const Color(0xFF69F0AE),
          ),
        );
    }
  }

  static ThemeData _buildBaseTheme({
    required Brightness brightness,
    required Color primaryColor,
    required Color accentColor,
  }) {
    final baseTextTheme = brightness == Brightness.dark
        ? ThemeData.dark().textTheme
        : ThemeData.light().textTheme;

    return ThemeData(
      brightness: brightness,
      primaryColor: primaryColor,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        brightness: brightness,
        primary: primaryColor,
        secondary: accentColor,
      ),
      scaffoldBackgroundColor: Colors.transparent,
      useMaterial3: true,
      textTheme: GoogleFonts.outfitTextTheme(baseTextTheme).copyWith(
        displayLarge: GoogleFonts.outfit(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        titleLarge: GoogleFonts.outfit(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        bodyLarge: GoogleFonts.outfit(
          fontSize: 16,
          color: Colors.white.withValues(alpha: 0.9),
        ),
        bodyMedium: GoogleFonts.outfit(
          fontSize: 14,
          color: Colors.white.withValues(alpha: 0.7),
        ),
      ),
    );
  }
}
