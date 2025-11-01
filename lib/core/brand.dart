
import 'package:flutter/material.dart';

class Brand {
  // Layra-ish palette
  static const Color primary = Color(0xFF0B74FF);
  static const Color primaryDark = Color(0xFF0A5ED1);
  static const Color accent = Color(0xFF6C9CFF);
  static const Color purple = Color(0xFF6A5BFF);
  static const Color success = Color(0xFF22C55E);

  static LinearGradient bgGradient = const LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0B74FF), Color(0xFF6A5BFF)],
  );
}
