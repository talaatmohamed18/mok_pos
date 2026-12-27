import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:mok_pos/core/router/app_router.dart';

class HelloScreen extends StatelessWidget {
  const HelloScreen({super.key, this.showDesignStatusBar = false});

  /// Enable only for a design preview with the device status bar hidden.
  final bool showDesignStatusBar;

  static const _blue = Color(0xFF1A72DD);
  static const _ink = Color(0xFF2A3256);
  static const _gray = Color(0xFFC4C4C4);

  static const _rubik = TextStyle(
    fontFamily: 'Rubik',
    fontWeight: FontWeight.w700,
    fontVariations: [FontVariation.weight(500)],
    fontSize: 16,
    letterSpacing: 0,
  );

  static const _chrome = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: Colors.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  );

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _chrome,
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
                    Positioned(
                      left: 66,
                      top: 36,
                      width: 133,
                      height: 133,
                      child: SvgPicture.asset(
                        "assets/icons/logo.svg",
                        excludeFromSemantics: true,
                      ),
                    ),
                    Positioned(
                      left: 159,
                      top: 61,
                      right: 24,
                      height: 28,
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'MokPOS.',
                          style: _rubik.copyWith(fontSize: 24, color: _blue),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 59,
                      top: 197,
                      width: 257,
                      height: 284,
                      child: SvgPicture.asset(
                        "assets/icons/hello.svg",
                        excludeFromSemantics: true,
                      ),
                    ),
                    Positioned(
                      left: 24,
                      right: 24,
                      top: 519,
                      height: 19,
                      child: Center(
                        child: Text(
                          'Easy Management for your Store.',
                          textAlign: TextAlign.center,
                          style: _rubik.copyWith(color: _ink),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 153,
                      top: 560,
                      child: Semantics(
                        label: 'Page 1 of 3',
                        child: Row(
                          children: [
                            _indicator(_blue),
                            const SizedBox(width: 8),
                            _indicator(_gray),
                            const SizedBox(width: 8),
                            _indicator(_gray),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 24,
                      right: 24,
                      top: 628,
                      height: 57,
                      child: _ButtonVisual(
                        label: 'Create new account',
                        onPressed: () => context.push(AppRouter.signupOwner),
                      ),
                    ),
                    Positioned(
                      left: 24,
                      right: 24,
                      top: 705,
                      height: 57,
                      child: _ButtonVisual(
                        label: 'Log in',
                        outlined: true,
                        onPressed: () => context.push(AppRouter.loginRole),
                      ),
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

  static Widget _indicator(Color color) => Container(
    width: 17.7917,
    height: 5,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(2),
    ),
  );
}

class _ButtonVisual extends StatelessWidget {
  const _ButtonVisual({
    required this.label,
    this.outlined = false,
    this.onPressed,
  });

  final String label;
  final bool outlined;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: outlined ? Colors.white : HelloScreen._blue,
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          border: outlined
              ? Border.all(
                  color: HelloScreen._blue,
                  width: 0.8,
                  strokeAlign: BorderSide.strokeAlignCenter,
                )
              : null,
        ),
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: HelloScreen._rubik.copyWith(
              color: outlined ? HelloScreen._blue : Colors.white,
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ),
    );
  }
}
