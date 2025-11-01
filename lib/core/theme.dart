import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'brand.dart';

class AppThemeData {
  final ThemeData light;
  final ThemeData dark;
  final ThemeMode themeMode;
  const AppThemeData({
    required this.light,
    required this.dark,
    this.themeMode = ThemeMode.system,
  });
}

final appThemeProvider = Provider<AppThemeData>((ref) {
  final baseLight = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Brand.primary,
      brightness: Brightness.light,
    ),
    textTheme: GoogleFonts.cairoTextTheme(),
  );
  final baseDark = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Brand.primary,
      brightness: Brightness.dark,
    ),
    textTheme: GoogleFonts.cairoTextTheme(
      ThemeData(brightness: Brightness.dark).textTheme,
    ),
  );

  CardThemeData cardTheme() => const CardThemeData(
    elevation: 0,
    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 0),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(18)),
    ),
  );

  InputDecorationThemeData inputTheme(ThemeData t) => InputDecorationThemeData(
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
  );

  ThemeData polish(ThemeData t) => t.copyWith(
    cardTheme: cardTheme(),
    appBarTheme: t.appBarTheme.copyWith(
      centerTitle: true,
      scrolledUnderElevation: 0,
    ),
    inputDecorationTheme: inputTheme(t),
  );

  return AppThemeData(light: polish(baseLight), dark: polish(baseDark));
});
