import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/core/l10n/locale_keys.g.dart';

import '../core/theme/app_theme.dart';

import 'shared.dart';

class CashierManualInputScreen extends StatelessWidget {
  const CashierManualInputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            CashierTopBar(title: LocaleKeys.cashier.tr()),
            SubHeaderBar(title: LocaleKeys.manual_input.tr()),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 16, 14, 16),
                child: Column(
                  children: [
                    // Outlined manual input panel
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: AppTheme.bgGray,
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              LocaleKeys.input_price.tr(),
                              style: TextStyle(
                                color: AppTheme.darkSlate,
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              '\$28.00',
                              style: TextStyle(
                                color: AppTheme.priceHintBlue,
                                fontSize: 25,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            const _ManualKeypadGrid(),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const CartSummaryBanner(
                      itemsText: '8 Items',
                      totalText: 'Total: \$89.00',
                    ),
                  ],
                ),
              ),
            ),
            const CashierBottomNavBar(activeIndex: 2),
          ],
        ),
      ),
    );
  }
}

class _ManualKeypadGrid extends StatelessWidget {
  const _ManualKeypadGrid();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 292,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Left 3x4 numeric pad
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: const [
                      _KeypadKey(label: '1'),
                      _KeypadKey(label: '2'),
                      _KeypadKey(label: '3'),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: const [
                      _KeypadKey(label: '4'),
                      _KeypadKey(label: '5'),
                      _KeypadKey(label: '6'),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: const [
                      _KeypadKey(label: '7'),
                      _KeypadKey(label: '8'),
                      _KeypadKey(label: '9'),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: const [
                      _KeypadKey(label: 'C'),
                      _KeypadKey(label: '0'),
                      _KeypadKey(label: '000'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Right column: Backspace + ENTER
          SizedBox(
            width: 86,
            child: Column(
              children: [
                SizedBox(
                  height: 138,
                  width: double.infinity,
                  child: _KeypadSurface(
                    onTap: () {},
                    child: const Icon(
                      Icons.backspace_outlined,
                      color: AppTheme.primaryBlue,
                      size: 32,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: SizedBox(
                    width: double.infinity,
                    child: Material(
                      color: AppTheme.primaryBlue,
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: () {},
                        child: const Center(
                          child: Text(
                            'ENTER',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KeypadKey extends StatelessWidget {
  const _KeypadKey({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: _KeypadSurface(
          onTap: () {},
          child: Text(
            label,
            style: const TextStyle(
              color: AppTheme.darkSlate,
              fontSize: 28,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

class _KeypadSurface extends StatelessWidget {
  const _KeypadSurface({required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0E000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: onTap,
          child: Center(child: child),
        ),
      ),
    );
  }
}
