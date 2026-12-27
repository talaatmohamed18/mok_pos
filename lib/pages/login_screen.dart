import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/core/router/app_router.dart';

class LoginRoleScreen extends StatelessWidget {
  const LoginRoleScreen({super.key});

  static const Color _primaryBlue = Color(0xFF156CE2);
  static const Color _headingSlate = Color(0xFF2B354D);
  static const Color _bodySlate = Color(0xFF3E4657);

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
                        width: 44,
                        height: 44,
                        child: Material(
                          color: _primaryBlue,
                          borderRadius: BorderRadius.circular(11),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(11),
                            onTap: () {
                              context.pop();
                            },
                            child: const Icon(
                              Icons.chevron_left,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Text(
                      'Log in',
                      style: TextStyle(
                        color: _primaryBlue,
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 34),

              // Welcome heading & subtitle
              const Text(
                'Welcome to MokPOS!',
                style: TextStyle(
                  color: _headingSlate,
                  fontSize: 27,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Select login as the owner or employee\nfirst to continue.',
                style: TextStyle(
                  color: _bodySlate,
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
                label: 'Log in as Owner',
                leading: SvgPicture.asset("assets/icons/ownerLogo.svg"),
                onPressed: () => context.push(AppRouter.loginOwner),
              ),
              const SizedBox(height: 10),

              // "Or" divider text
              const Center(
                child: Text(
                  'Or',
                  style: TextStyle(
                    color: _bodySlate,
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Log in as Employee button
              _RoleLoginButton(
                label: 'Log in as Employee',
                leading: SvgPicture.asset("assets/icons/employeeLogo.svg"),
                onPressed: () => context.push(AppRouter.loginEmployee),
              ),
              const SizedBox(height: 12),

              // Footer: Don't have an account? Sign Up
              Center(
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      color: _bodySlate,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                    ),
                    children: [
                      TextSpan(text: "Don't have an account? "),
                      TextSpan(
                        text: 'Sign Up',
                        style: TextStyle(
                          color: _primaryBlue,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline,
                          decorationColor: _primaryBlue,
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
