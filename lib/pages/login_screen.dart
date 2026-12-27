import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, this.showDesignStatusBar = false});

  /// Enable only for a reference preview with the device status bar hidden.
  final bool showDesignStatusBar;

  static const _blue = Color(0xFF1A72DD);
  static const _ink = Color(0xFF2A3256);

  static TextStyle _rubik(
    double size, {
    Color color = _ink,
    bool medium = false,
    double? height,
  }) => TextStyle(
    fontFamily: 'Rubik',
    fontSize: size,
    color: color,
    fontWeight: medium ? FontWeight.w500 : FontWeight.w400,
    fontVariations: [FontVariation.weight(medium ? 500 : 400)],
    letterSpacing: 0,
    height: height,
    decoration: TextDecoration.none,
  );

  static Widget _art(String name, double x, double y, double w, double h) =>
      Positioned(
        left: x,
        top: y,
        width: w,
        height: h,
        child: Image.asset(
          'assets/$name.png',
          fit: BoxFit.fill,
          excludeFromSemantics: true,
        ),
      );

  static Widget _label(String text, double x, double y, TextStyle style) =>
      Positioned(
        left: x,
        top: y,
        child: Text(text, style: style),
      );

  static Widget _role(
    String label,
    String asset,
    double y,
    double iconY,
    double iconH, {
    double labelX = 0,
  }) => Positioned(
    left: 24,
    right: 24,
    top: y,
    height: 57,
    child: DecoratedBox(
      decoration: const BoxDecoration(
        color: _blue,
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      child: Stack(
        children: [
          _art(asset, 22, iconY, 21, iconH),
          Center(
            child: Transform.translate(
              offset: Offset(labelX, 0),
              child: Text(
                label,
                style: _rubik(16, color: Colors.white, medium: true),
              ),
            ),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => AnnotatedRegion<SystemUiOverlayStyle>(
    value: SystemUiOverlayStyle.dark.copyWith(
      statusBarColor: Colors.transparent,
    ),
    child: Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        bottom: false,
        child: SizedBox.expand(
          child: FittedBox(
            fit: BoxFit.contain,
            child: SizedBox(
              width: 375,
              height: 812,
              child: Stack(
                children: [
                  if (showDesignStatusBar)
                    _art('design_status_bar', 13, 10, 350, 17),
                  _art('login_back', 24, 40, 34, 34),
                  _label(
                    'Log in',
                    156,
                    42,
                    _rubik(22, color: _blue, medium: true),
                  ),
                  _label(
                    'Welcome to MokPOS!',
                    24,
                    111,
                    _rubik(24, medium: true),
                  ),
                  _label(
                    'Select login as the owner or employee\nfirst to continue.',
                    24,
                    150,
                    _rubik(16, height: 19 / 16),
                  ),
                  _art('login_art', 107, 238, 162, 187),
                  _role(
                    'Log in as Owner',
                    'login_owner',
                    475,
                    17,
                    22,
                    labelX: -0.5,
                  ),
                  _label('Or', 181.33, 542, _rubik(12)),
                  _role('Log in as Employee', 'login_employee', 570, 18, 21),
                  _label("Don't have an account?", 97, 637, _rubik(12)),
                  _label(
                    'Sign Up',
                    233,
                    637,
                    _rubik(12, color: _blue, medium: true),
                  ),
                  const Positioned(
                    left: 233,
                    top: 650.55,
                    width: 44.42,
                    height: 0.98,
                    child: ColoredBox(color: _blue),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
