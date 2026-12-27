import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class EmployeeLoginScreen extends StatelessWidget {
  const EmployeeLoginScreen({super.key});

  static const Color primaryColor = Color(0xFF2476D9);
  static const Color textColor = Color(0xFF293452);
  static const Color fieldColor = Color(0xFFF1F1F1);
  static const Color infoColor = Color(0xFFEAF2FC);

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
                      const Text(
                        'Log in as Employee',
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: 23,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 42),

                // Cashier Code
                _buildLabel('Cashier code'),

                const SizedBox(height: 10),

                _buildTextField(hint: 'ABC23654'),

                const SizedBox(height: 22),

                // Password
                _buildLabel('Password'),

                const SizedBox(height: 10),

                _buildTextField(hint: 'At least 8 characters'),

                const SizedBox(height: 43),

                // Login Button
                _buildLoginButton(),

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
        color: textColor,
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

  // Login Button
  Widget _buildLoginButton() {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: const Text(
          'Login',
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
        color: infoColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Text(
        'Use the cashier code that can be '
        'created by the Owner in Manage '
        'Store -> Cashier Code',
        style: TextStyle(
          color: textColor,
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.25,
        ),
      ),
    );
  }
}
