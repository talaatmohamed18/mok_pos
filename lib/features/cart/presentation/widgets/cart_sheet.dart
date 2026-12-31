import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/cart_cubit.dart';

class CartSheet extends StatelessWidget {
  const CartSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) => ListView(
        shrinkWrap: true,
        children: [
          for (final item in state.items)
            ListTile(
              title: Text(item.product.name),
              subtitle: Text(
                (item.product.price * item.quantity).toStringAsFixed(2),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () =>
                        context.read<CartCubit>().decrease(item.product),
                    icon: const Icon(Icons.remove),
                  ),
                  Text('${item.quantity}'),
                  IconButton(
                    onPressed: () =>
                        context.read<CartCubit>().add(item.product),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
