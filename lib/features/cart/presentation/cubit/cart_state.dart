part of 'cart_cubit.dart';

class CartState {
  const CartState([this.items = const []]);
  final List<CartItem> items;

  int get count => items.fold(0, (sum, i) => sum + i.quantity);

  int get total =>
      items.fold(0, (sum, i) => sum + i.product.price * i.quantity);
}
