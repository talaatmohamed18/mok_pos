import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../catalog/domain/product.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState());

  void add(Product product) {
    final items = [...state.items];
    final index = items.indexWhere((i) => i.product.id == product.id);
    if (index == -1) {
      items.add(CartItem(product, 1));
    } else {
      items[index] = CartItem(product, items[index].quantity + 1);
    }

    emit(CartState(items));
  }

  void decrease(Product product) {
    final index = state.items.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (index == -1) return;

    final items = [...state.items];
    final quantity = items[index].quantity;
    if (quantity == 1) {
      items.removeAt(index);
    } else {
      items[index] = CartItem(product, quantity - 1);
    }

    emit(CartState(items));
  }
}

class CartItem {
  const CartItem(this.product, this.quantity);
  final Product product;
  final int quantity;
}
