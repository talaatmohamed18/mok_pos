import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/core/router/app_router.dart';

import '../core/l10n/locale_keys.g.dart';
import '../core/theme/app_theme.dart';

class EmployeeLoginScreen extends StatelessWidget {
  const EmployeeLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                        LocaleKeys.login_as_employee.tr(),
                        style: TextStyle(
                          color: AppTheme.primaryColor,
                          fontSize: 23,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 42),

                // Cashier Code
                _buildLabel(LocaleKeys.cashier_code.tr()),

                const SizedBox(height: 10),

                _buildTextField(hint: 'ABC23654'),

                const SizedBox(height: 22),

                // Password
                _buildLabel(LocaleKeys.password.tr()),

                const SizedBox(height: 10),

                _buildTextField(hint: LocaleKeys.at_least_8_characters.tr()),

                const SizedBox(height: 43),

                // Login Button
                _buildLoginButton(context),

                const SizedBox(height: 43),

                // Information Container
                _buildInfoContainer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Text Label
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

  // Text Field UI
  Widget _buildTextField({required String hint}) {
    return Container(
      height: 59,
      width: double.infinity,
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

  // Login Button
  Widget _buildLoginButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: () => context.go(AppRouter.home),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Text(
          LocaleKeys.login.tr(),
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // Information Container
  Widget _buildInfoContainer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 20),
      decoration: BoxDecoration(
        color: AppTheme.borderGray,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        LocaleKeys.employee_page_hint.tr(),
        style: TextStyle(
          color: AppTheme.textColor,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.25,
        ),
      ),
    );
  }
}
