import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static const Color primaryBlue = Color(0xFF1A72DD);
  static const Color scaffoldBackgroundColor = Color(0xFFFFFFFF);
  static const Color appBarBackgroundColor = Color(0xFFFFFFFF);
  static const Color inactiveTabGray = Color(0xFFC4C8D0);

  static const Color darkSlate = Color(0xFF2B354D);
  static const Color mutedGray = Color(0xFF9AA1AC);
  static const Color bgGray = Color(0xFFF3F4F6);
  static const Color borderGray = Color(0xFFE5E7EB);
  static const Color dangerRed = Color(0xFFE5251A);

  static const Color priceHintBlue = Color(0xFFC3D7F5);
  static const Color focusPurple = Color(0xFF9E5CF7);

  static const Color bodySlate = Color(0xFF3E4657);
  static const Color textColor = Color(0xFF252F55);

  static ThemeData get light => ThemeData(
    fontFamily: 'Rubik',
    colorScheme: ColorScheme.fromSeed(seedColor: primaryBlue)
        .copyWith(primary: primaryBlue, onPrimary: Colors.white),

    scaffoldBackgroundColor: scaffoldBackgroundColor,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: appBarBackgroundColor,
      foregroundColor: primaryBlue,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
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
