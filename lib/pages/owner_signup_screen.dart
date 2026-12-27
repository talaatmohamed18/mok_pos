import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SignUpOwnerScreen extends StatelessWidget {
  const SignUpOwnerScreen({super.key});

  static const Color _primaryBlue = Color(0xFF1A73E8);
  static const Color _labelColor = Color(0xFF263248);
  static const Color _fieldFill = Color(0xFFF2F2F2);
  static const Color _hintColor = Color(0xFF8E9299);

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
                        child: Material(
                          color: _primaryBlue,
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => context.pop(),
                            child: SvgPicture.asset(
                              "assets/icons/arrowBackButton.svg",
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Text(
                      'Sign Up',
                      style: TextStyle(
                        color: _primaryBlue,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 36),

              // Email field
              const _FieldLabel(text: 'Email'),
              const SizedBox(height: 10),
              const _RoundedField(
                hintText: 'Email or Phone Number',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 24),

              // Phone Number field
              const _FieldLabel(text: 'Phone Number'),
              const SizedBox(height: 10),
              const _RoundedField(
                hintText: '0821452384425',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 24),

              // Password field
              const _FieldLabel(text: 'Password'),
              const SizedBox(height: 10),
              _RoundedField(
                hintText: 'At least 8 characters',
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
                    backgroundColor: _primaryBlue,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Sign up',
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
        color: SignUpOwnerScreen._labelColor,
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
          fillColor: SignUpOwnerScreen._fieldFill,
          hintText: hintText,
          hintStyle: const TextStyle(
            color: SignUpOwnerScreen._hintColor,
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 22,
            vertical: 20,
          ),
          suffixIcon: suffixIcon == null
              ? null
              : Padding(
                  padding: const EdgeInsets.only(right: 18),
                  child: suffixIcon,
                ),
        ),
      ),
    );
  }
}
