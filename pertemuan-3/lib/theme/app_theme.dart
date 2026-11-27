import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primarySwatch: Colors.teal,
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.teal,
        primary: Colors.teal,
      ),
      scaffoldBackgroundColor: Colors.tealAccent[100],
      // Mengosongkan styling font sesuai aturan tugas (Font Default)
    );
  }
}