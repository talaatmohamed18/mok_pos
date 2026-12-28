import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/core/theme/app_theme.dart';

import '../core/l10n/locale_keys.g.dart';

class SignUpOwnerScreen extends StatelessWidget {
  const SignUpOwnerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar: back button + centered title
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
                      LocaleKeys.sign_up.tr(),
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),

              // Email field
              _FieldLabel(text: LocaleKeys.email.tr()),
              const SizedBox(height: 10),
              _RoundedField(
                hintText: LocaleKeys.email_or_phone_number.tr(),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 24),

              // Phone Number field
              _FieldLabel(text: LocaleKeys.phone_number.tr()),
              const SizedBox(height: 10),
              _RoundedField(
                hintText: LocaleKeys.hint_phone_number.tr(),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 24),

              // Password field
              _FieldLabel(text: LocaleKeys.password.tr()),
              const SizedBox(height: 10),
              _RoundedField(
                hintText: LocaleKeys.at_least_8_characters.tr(),
                obscureText: true,
                suffixIcon: GestureDetector(
                  onTap: () {},
                  child: SvgPicture.asset(
                    "assets/icons/closedEye.svg",
                    width: 4,
                  ),
                ),
              ),
              const SizedBox(height: 44),

              // Login button
              SizedBox(
                width: double.infinity,
                height: 62,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    LocaleKeys.sign_up.tr(),
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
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

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppTheme.textColor,
        fontSize: 17,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _RoundedField extends StatelessWidget {
  const _RoundedField({
    required this.hintText,
    this.keyboardType,
    this.obscureText = false,
    this.suffixIcon,
  });

  final String hintText;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: TextFormField(
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          filled: true,
          fillColor: AppTheme.fieldColor,
          hintText: hintText,
          hintStyle: const TextStyle(
            color: AppTheme.hintColor,
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 20,
          ),
          suffixIcon: suffixIcon == null
              ? null
              : Padding(padding: const EdgeInsets.all(12), child: suffixIcon),
        ),
      ),
    );
  }
}
