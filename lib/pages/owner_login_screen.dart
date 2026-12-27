import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class OwnerLoginScreen extends StatelessWidget {
  const OwnerLoginScreen({super.key});

  static const Color primaryColor = Color(0xFF2075E8);
  static const Color textColor = Color(0xFF252F55);
  static const Color fieldColor = Color(0xFFF1F1F1);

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
                      const Center(
                        child: Text(
                          'Log in as Owner',
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: SizedBox(
                          width: 44,
                          height: 44,
                          child: Material(
                            color: primaryColor,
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
                    ],
                  ),
                ),

                const SizedBox(height: 42),

                // Email or Phone Number
                _buildLabel('Email or Phone Number'),
                const SizedBox(height: 10),
                _buildTextField(hint: 'Email or Phone Number'),

                const SizedBox(height: 22),

                // Password
                _buildLabel('Password'),
                const SizedBox(height: 10),
                _buildTextField(hint: 'At least 8 characters'),

                const SizedBox(height: 22),

                // Send OTP
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text(
                    'Send OTP:',
                    style: TextStyle(
                      color: textColor,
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
                        title: 'Email',
                        isSelected: false,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 11,
                      child: _buildOtpButton(
                        icon: Icons.chat_outlined,
                        title: 'WhatsApp',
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
                      child: _buildOtpButton(icon: Icons.sms, title: 'SMS'),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 11,
                      child: _buildOtpButton(
                        icon: Icons.phone_in_talk_outlined,
                        title: 'Missed Call',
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
                    child: const Text(
                      'Login',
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
                    'Forgot Password?',
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.underline,
                      decorationColor: primaryColor,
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
        color: textColor,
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
        color: fieldColor,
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
        color: isSelected ? primaryColor : fieldColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: isSelected ? Colors.white : textColor, size: 22),
          const SizedBox(width: 14),
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isSelected ? Colors.white : textColor,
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
