import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/core/theme/app_theme.dart';

class CashierTopBar extends StatelessWidget {
  const CashierTopBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset("assets/icons/menu.svg"),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.primaryBlue,
                fontSize: 23,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 28),
        ],
      ),
    );
  }
}

class SubHeaderBar extends StatelessWidget {
  const SubHeaderBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: AppTheme.borderGray),
          bottom: BorderSide(color: AppTheme.borderGray),
        ),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: AppTheme.darkSlate,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class CartSummaryBanner extends StatelessWidget {
  const CartSummaryBanner({
    super.key,
    required this.itemsText,
    required this.totalText,
  });

  final String itemsText;
  final String totalText;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppTheme.primaryBlue,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x261565D8),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.shopping_cart_outlined,
            color: Colors.white,
            size: 24,
          ),
          const SizedBox(width: 14),
          Text(
            itemsText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            totalText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class CashierBottomNavBar extends StatelessWidget {
  const CashierBottomNavBar({super.key, required this.activeIndex});

  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 14,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 78,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.grid_view_rounded,
                  color: activeIndex == 0
                      ? AppTheme.primaryBlue
                      : AppTheme.inactiveTabGray,
                  size: 32,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.auto_awesome,
                  color: activeIndex == 1
                      ? AppTheme.primaryBlue
                      : AppTheme.inactiveTabGray,
                  size: 32,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.edit_note_rounded,
                  color: activeIndex == 2
                      ? AppTheme.primaryBlue
                      : AppTheme.inactiveTabGray,
                  size: 34,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
