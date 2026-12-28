import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/core/l10n/locale_keys.g.dart';
import 'package:mok_pos/core/router/app_router.dart';
import 'package:mok_pos/core/theme/app_theme.dart';

class LoginRoleScreen extends StatelessWidget {
  const LoginRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar: back button + centered "Log in" title
              SizedBox(
                height: 44,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 40,
                        height: 40,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => context.pop(),
                          child: SvgPicture.asset(
                            "assets/icons/arrowBackButton.svg",
                          ),
                        ),
                      ),
                    ),
                    Text(
                      LocaleKeys.login.tr(),
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 34),

              // Welcome heading & subtitle
              Text(
                LocaleKeys.welcome_to_mokpos.tr(),
                style: TextStyle(
                  color: AppTheme.headingSlate,
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                LocaleKeys.choose_role.tr(),
                style: TextStyle(
                  color: AppTheme.bodySlate,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 36),

              // Center illustration (two overlapping UI cards)
              const Center(child: _RoleIllustration()),
              const SizedBox(height: 44),

              // Log in as Owner button
              _RoleLoginButton(
                label: LocaleKeys.login_as_owner.tr(),
                leading: SvgPicture.asset("assets/icons/ownerLogo.svg"),
                onPressed: () => context.push(AppRouter.loginOwner),
              ),
              const SizedBox(height: 10),

              // "Or" divider text
              Center(
                child: Text(
                  LocaleKeys.or.tr(),
                  style: TextStyle(
                    color: AppTheme.bodySlate,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Log in as Employee button
              _RoleLoginButton(
                label: LocaleKeys.login_as_employee.tr(),
                leading: SvgPicture.asset("assets/icons/employeeLogo.svg"),
                onPressed: () => context.push(AppRouter.loginEmployee),
              ),
              const SizedBox(height: 12),

              // Footer: Don't have an account? Sign Up
              Center(
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      color: AppTheme.bodySlate,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(text: LocaleKeys.dont_have_an_account.tr()),
                      TextSpan(
                        text: LocaleKeys.sign_up.tr(),
                        style: TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: AppTheme.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleLoginButton extends StatelessWidget {
  const _RoleLoginButton({
    required this.label,
    required this.leading,
    required this.onPressed,
  });

  final String label;
  final Widget leading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: onPressed,
        child: Row(
          children: [
            SizedBox(width: 36, child: Center(child: leading)),
            Expanded(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 36),
          ],
        ),
      ),
    );
  }
}

class _RoleIllustration extends StatelessWidget {
  const _RoleIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      height: 235,
      child: SvgPicture.asset("assets/icons/login.svg"),
    );
  }
}
