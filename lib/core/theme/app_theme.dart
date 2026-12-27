import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const Color _primaryColor = Color(0xFF1A72DD);
  static const Color _scaffoldBackgroundColor = Color(0xFFFFFFFF);
  static const Color _appBarBackgroundColor = Color(0xFFFFFFFF);

  static ThemeData get light => ThemeData(
    fontFamily: 'Rubik',
    colorScheme: ColorScheme.fromSeed(seedColor: _primaryColor)
        .copyWith(primary: _primaryColor, onPrimary: Colors.white),

    scaffoldBackgroundColor: _scaffoldBackgroundColor,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: _appBarBackgroundColor,
      foregroundColor: _primaryColor,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 26),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
