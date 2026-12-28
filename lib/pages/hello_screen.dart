import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:mok_pos/core/l10n/locale_keys.g.dart';
import 'package:mok_pos/core/router/app_router.dart';
import 'package:mok_pos/core/theme/app_theme.dart';

class HelloScreen extends StatelessWidget {
  const HelloScreen({super.key});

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
                          style: TextStyle(fontSize: 24, color: Colors.blue),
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
                            _indicator(Colors.blue),
                            const SizedBox(width: 8),
                            _indicator(Colors.grey),
                            const SizedBox(width: 8),
                            _indicator(Colors.grey),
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
                        label: LocaleKeys.create_new_account.tr(),
                        onPressed: () => context.push(AppRouter.signupOwner),
                      ),
                    ),
                    Positioned(
                      left: 24,
                      right: 24,
                      top: 705,
                      height: 57,
                      child: _ButtonVisual(
                        label: LocaleKeys.login.tr(),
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
          color: outlined
              ? AppTheme.scaffoldBackgroundColor
              : AppTheme.primaryColor,
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          border: outlined
              ? Border.all(
                  color: AppTheme.primaryColor,
                  width: 0.8,
                  strokeAlign: BorderSide.strokeAlignCenter,
                )
              : null,
        ),
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: outlined
                  ? AppTheme.primaryColor
                  : AppTheme.scaffoldBackgroundColor,
              decoration: TextDecoration.none,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
