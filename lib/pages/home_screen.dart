import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mok_pos/core/router/app_router.dart';
import 'package:mok_pos/features/catalog/presentation/cubit/category_cubit.dart';

import '../core/l10n/locale_keys.g.dart';
import '../core/theme/app_theme.dart';
import '../features/cart/presentation/cubit/cart_cubit.dart';
import '../features/cart/presentation/widgets/cart_sheet.dart';
import '../features/catalog/domain/product.dart';
import '../features/catalog/presentation/widgets/product_card.dart';

class HomeAfterLoginScreen extends StatefulWidget {
  const HomeAfterLoginScreen({super.key});

  @override
  State<HomeAfterLoginScreen> createState() => _HomeAfterLoginScreenState();
}

class _HomeAfterLoginScreenState extends State<HomeAfterLoginScreen> {
  bool _isListView = false;

  static const List<Product> _products = [
    Product(
      id: '1',
      name: 'Salad Tuna',
      categoryId: 'Sea Food',
      subtitle: '(Must choose level)',
      price: 10,
      imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=600&q=80',
    ),
    Product(
      id: '2',
      name: 'Salad Egg',
      categoryId: "Vegtrian",
      subtitle: null,
      price: 7,
      imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?auto=format&fit=crop&w=600&q=80',
    ),
    Product(
      id: '3',
      name: 'Wagyu Sate',
      categoryId: "Meat",
      subtitle: null,
      price: 27,
      imageUrl: 'https://images.unsplash.com/photo-1529692236671-f1f6cf9683ba?auto=format&fit=crop&w=600&q=80',
    ),
    Product(
      id: '4',
      name: 'Wagyu Black Paper',
      categoryId: "Mixed",
      subtitle: '(Must choose level)',
      price: 20,
      imageUrl: 'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=600&q=80',
    ),
  ];

  void _toggleViewMode() {
    setState(() => _isListView = !_isListView);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => CategoryCubit(),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // Top App Bar
              Container(
                color: AppTheme.appBarBackgroundColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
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
                        LocaleKeys.cashier.tr(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppTheme.primaryBlue,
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
              BlocBuilder<CategoryCubit, String?>(
                builder: (context, state) {
                  return Container(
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
                            padding: const EdgeInsetsDirectional.only(
                              start: 18,
                            ),
                            child: DropdownMenu<String?>(
                              initialSelection: null,
                              onSelected: (value) =>
                                  context.read<CategoryCubit>().select(value),
                              // enableSearch: true,
                              // enableFilter: true,
                              // requestFocusOnTap: true,
                              inputDecorationTheme: InputDecorationTheme(
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.transparent,
                                  ),
                                ),
                              ),
                              dropdownMenuEntries: [
                                DropdownMenuEntry(
                                  value: null,
                                  label: LocaleKeys.all_product.tr(),
                                ),
                                DropdownMenuEntry(
                                  value: 'Sea Food',
                                  label: "Sea Food",
                                ),
                                DropdownMenuEntry(
                                  value: "Vegtrian",
                                  label: "Vegtrian",
                                ),
                                DropdownMenuEntry(value: "Meat", label: "Meat"),
                                DropdownMenuEntry(
                                  value: "Mixed",
                                  label: "Mixed",
                                ),
                              ],
                            ),
                          ),
                        ),
                        const _ToolbarDivider(),
                        _ToolbarIconButton(icon: "searchIcon", onTap: () {}),
                        const _ToolbarDivider(),
                        _ToolbarIconButton(icon: "barCodeIcon", onTap: () {}),
                        const _ToolbarDivider(),
                        _ToolbarIconButton(
                          icon: _isListView ? "gridIcon" : "listIcon",
                          onTap: _toggleViewMode,
                        ),
                      ],
                    ),
                  );
                },
              ),

              // Product Grid + Cart Summary Banner
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(10, 22, 10, 18),
                  child: BlocBuilder<CategoryCubit, String?>(
                    builder: (context, state) {
                      final visible = state == null
                          ? _products
                          : _products
                                .where((product) => product.categoryId == state)
                                .toList();
                      return Column(
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            child: _isListView
                                ? ListView.separated(
                                    // padding: EdgeInsets.only(top: 18),
                                    key: const ValueKey('list_view'),
                                    itemCount: visible.length,
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(height: 16),
                                    itemBuilder: (context, index) {
                                      return _ProductListTile(
                                        item: visible[index],
                                        onAdd: () => context
                                            .read<CartCubit>()
                                            .add(visible[index]),
                                      );
                                    },
                                  )
                                : GridView.builder(
                                    itemCount: visible.length,
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithMaxCrossAxisExtent(
                                          maxCrossAxisExtent: 220,
                                          crossAxisSpacing: 18,
                                          mainAxisSpacing: 22,
                                          mainAxisExtent: 254,
                                        ),
                                    itemBuilder: (context, index) {
                                      return ProductCard(
                                        item: visible[index],
                                        onAdd: () => context
                                            .read<CartCubit>()
                                            .add(visible[index]),
                                        onDecrease: () => context
                                            .read<CartCubit>()
                                            .decrease(visible[index]),
                                      );
                                    },
                                  ),
                          ),
                          const SizedBox(height: 28),
                        ],
                      );
                    },
                  ),
                ),
              ),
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
                            : AppTheme.primaryBlue,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: const [
                          BoxShadow(
                            color: AppTheme.mutedGray,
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
                          onPressed: () => context.push(AppRouter.home),
                          icon: SvgPicture.asset("assets/icons/homeIcon.svg"),
                        ),
                        IconButton(
                          onPressed: () => context.push(AppRouter.favouriteTab),
                          icon: SvgPicture.asset("assets/icons/favIcon.svg"),
                        ),
                        IconButton(
                          onPressed: () =>
                              context.push(AppRouter.manualInputTab),
                          icon: SvgPicture.asset(
                            "assets/icons/manualInputIcon.svg",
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
      ),
    );
  }
}

class _ToolbarIconButton extends StatelessWidget {
  const _ToolbarIconButton({required this.icon, required this.onTap});

  final String icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: double.infinity,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: SvgPicture.asset("assets/icons/$icon.svg"),
        ),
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

class _ProductListTile extends StatelessWidget {
  const _ProductListTile({required this.item, required this.onAdd});

  final Product item;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    const Color mutedGray = Color(0xFF9AA1AC);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              width: 112,
              height: 96,
              child: Image.network(
                item.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: const Color(0xFFE5E7EB),
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.restaurant,
                    color: mutedGray,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppTheme.darkSlate,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (item.subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: mutedGray, fontSize: 12.5),
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  item.price.toString(),
                  style: TextStyle(
                    color: AppTheme.primaryBlue,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: onAdd,
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 40,
              height: 40,
              child: SvgPicture.asset("assets/icons/add.svg"),
            ),
          ),
        ],
      ),
    );
  }
}
