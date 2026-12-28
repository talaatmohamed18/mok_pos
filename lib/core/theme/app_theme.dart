import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const Color primaryColor = Color(0xFF1A72DD);
  static const Color scaffoldBackgroundColor = Color(0xFFFFFFFF);
  static const Color appBarBackgroundColor = Color(0xFFFFFFFF);

  static const Color darkSlate = Color(0xFF2B354D);
  static const Color bodySlate = Color(0xFF3E4657);
  static const Color textColor = Color(0xFF252F55);
  static const Color borderGray = Color(0xFFF1F1F1);
  static const Color hintColor = Color(0xFF8E9299);
  static const Color mutedGray = Color(0xFF9AA1AC);

  static ThemeData get light => ThemeData(
    fontFamily: 'Rubik',
    colorScheme: ColorScheme.fromSeed(seedColor: primaryColor)
        .copyWith(primary: primaryColor, onPrimary: Colors.white),

    scaffoldBackgroundColor: scaffoldBackgroundColor,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: appBarBackgroundColor,
      foregroundColor: primaryColor,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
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
