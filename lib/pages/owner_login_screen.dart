import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/core/theme/app_theme.dart';

import '../core/l10n/locale_keys.g.dart';

class OwnerLoginScreen extends StatelessWidget {
  const OwnerLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                SizedBox(
                  height: 44,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Center(
                        child: Text(
                          LocaleKeys.login_as_owner.tr(),
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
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
                    ],
                  ),
                ),

                const SizedBox(height: 42),

                // Email or Phone Number
                _buildLabel(LocaleKeys.email_or_phone_number.tr()),
                const SizedBox(height: 10),
                _buildTextField(hint: LocaleKeys.email_or_phone_number.tr()),

                const SizedBox(height: 22),

                // Password
                _buildLabel(LocaleKeys.password.tr()),
                const SizedBox(height: 10),
                _buildTextField(hint: LocaleKeys.at_least_8_characters.tr()),

                const SizedBox(height: 22),

                // Send OTP
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text(
                    LocaleKeys.send_otp.tr(),
                    style: TextStyle(
                      color: AppTheme.textColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // OTP Options - First Row
                Row(
                  children: [
                    Expanded(
                      flex: 9,
                      child: _buildOtpButton(
                        icon: Icons.email,
                        title: LocaleKeys.email.tr(),
                        isSelected: false,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 11,
                      child: _buildOtpButton(
                        icon: Icons.chat_outlined,
                        title: LocaleKeys.whatsapp.tr(),
                        isSelected: true,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // OTP Options - Second Row
                Row(
                  children: [
                    Expanded(
                      flex: 8,
                      child: _buildOtpButton(
                        icon: Icons.sms,
                        title: LocaleKeys.sms.tr(),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 11,
                      child: _buildOtpButton(
                        icon: Icons.phone_in_talk_outlined,
                        title: LocaleKeys.missed_call.tr(),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 42),

                // Login Button
                SizedBox(
                  width: double.infinity,
                  height: 61,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      LocaleKeys.login.tr(),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Forgot Password
                Center(
                  child: Text(
                    LocaleKeys.forgot_password.tr(),
                    style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                      decorationColor: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Label Widget
  Widget _buildLabel(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: AppTheme.textColor,
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  // Text Field Widget
  Widget _buildTextField({required String hint}) {
    return Container(
      height: 59,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: AppTheme.borderGray,
        borderRadius: BorderRadius.circular(18),
      ),
      child: TextFormField(
        decoration: InputDecoration(
          hint: Text(
            hint,
            style: const TextStyle(
              color: Color(0xFF9299AB),
              fontSize: 13,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  // OTP Button Widget
  Widget _buildOtpButton({
    required IconData icon,
    required String title,
    bool isSelected = false,
  }) {
    return Container(
      height: 39,
      padding: const EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryColor : AppTheme.borderGray,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.white : AppTheme.textColor,
            size: 22,
          ),
          const SizedBox(width: 14),
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isSelected ? Colors.white : AppTheme.textColor,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
