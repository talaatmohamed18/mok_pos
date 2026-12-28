import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/core/l10n/locale_keys.g.dart';
import 'package:mok_pos/core/theme/app_theme.dart';
import 'package:mok_pos/features/catalog/domain/product.dart';
import 'package:mok_pos/features/catalog/presentation/widgets/product_card.dart';

import '../features/cart/presentation/cubit/cart_cubit.dart';
import '../features/cart/presentation/cubit/widgets/cart_sheet.dart';

class HomeAfterLoginScreen extends StatelessWidget {
  const HomeAfterLoginScreen({super.key});

  static const List<Product> _products = [
    Product(
      id: '1',
      name: 'Salad Tuna',
      subtitle: '(Must choose level)',
      price: 10,
      imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=600&q=80',
    ),
    Product(
      id: '2',
      name: 'Salad Egg',
      subtitle: null,
      price: 7,
      imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=600&q=80',
    ),
    Product(
      id: '3',
      name: 'Wagyu Sate',
      subtitle: null,
      price: 27,
      imageUrl: 'https://images.unsplash.com/photo-1529692236671-f1f6cf9683ba?auto=format&fit=crop&w=600&q=80',
    ),
    Product(
      id: '4',
      name: 'Wagyu Black Paper',
      subtitle: '(Must choose level)',
      price: 20,
      imageUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=600&q=80',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top App Bar
            Container(
              color: AppTheme.appBarBackgroundColor,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.menu,
                      color: AppTheme.primaryColor,
                      size: 28,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  Expanded(
                    child: Text(
                      LocaleKeys.cashier.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppTheme.primaryColor,
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 28),
                ],
              ),
            ),

            // Filter & Action Toolbar
            Container(
              height: 58,
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: AppTheme.borderGray),
                  bottom: BorderSide(color: AppTheme.borderGray),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 11,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        children: [
                          Text(
                            LocaleKeys.all_product.tr(),
                            style: TextStyle(
                              color: AppTheme.darkSlate,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.keyboard_arrow_down,
                            color: AppTheme.darkSlate,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const _ToolbarDivider(),
                  _ToolbarIconButton(icon: Icons.search, onTap: () {}),
                  const _ToolbarDivider(),
                  _ToolbarIconButton(icon: Icons.qr_code_scanner, onTap: () {}),
                  const _ToolbarDivider(),
                  _ToolbarIconButton(
                    icon: Icons.format_list_bulleted,
                    onTap: () {},
                  ),
                ],
              ),
            ),

            // Product Grid + Cart Summary Banner
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(10, 22, 10, 18),
                child: Column(
                  children: [
                    GridView.builder(
                      itemCount: _products.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 18,
                            mainAxisSpacing: 22,
                            mainAxisExtent: 254,
                            // childAspectRatio: 0.72,
                          ),
                      itemBuilder: (context, index) {
                        return ProductCard(
                          item: _products[index],
                          onAdd: () =>
                              context.read<CartCubit>().add(_products[index]),
                          onDecrease: () => context.read<CartCubit>().decrease(
                            _products[index],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 28),

                    // Cart Summary Bar
                    BlocBuilder<CartCubit, CartState>(
                      builder: (context, state) => Padding(
                        padding: const EdgeInsets.all(12),
                        child: InkWell(
                          onTap: state.count == 0
                              ? null
                              : () => showModalBottomSheet<void>(
                                  context: context,
                                  builder: (_) => const CartSheet(),
                                ),
                          child: Container(
                            height: 62,
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: state.count == 0
                                  ? AppTheme.mutedGray
                                  : AppTheme.primaryColor,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppTheme.hintColor,
                                  blurRadius: 12,
                                  offset: Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.shopping_cart_outlined,
                                  color: Colors.white,
                                  size: 24,
                                ),
                                SizedBox(width: 14),
                                Text(
                                  '${state.count} ${LocaleKeys.items.tr()}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Spacer(),
                                Text(
                                  '${LocaleKeys.total.tr()}: ${state.total} ${LocaleKeys.egp.tr()}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Navigation Bar
            Container(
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
                  height: 66,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.grid_view_rounded,
                          color: AppTheme.primaryColor,
                          size: 32,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.auto_awesome,
                          color: AppTheme.hintColor,
                          size: 32,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.edit_note_rounded,
                          color: AppTheme.hintColor,
                          size: 34,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToolbarIconButton extends StatelessWidget {
  const _ToolbarIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58,
      height: double.infinity,
      child: InkWell(
        onTap: onTap,
        child: Icon(icon, color: AppTheme.darkSlate, size: 24),
      ),
    );
  }
}

class _ToolbarDivider extends StatelessWidget {
  const _ToolbarDivider();

  @override
  Widget build(BuildContext context) {
    return const VerticalDivider(
      width: 1,
      thickness: 1,
      color: AppTheme.borderGray,
    );
  }
}
