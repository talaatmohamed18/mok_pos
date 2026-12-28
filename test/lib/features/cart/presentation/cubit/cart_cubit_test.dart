import 'package:flutter_test/flutter_test.dart';
import 'package:mok_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:mok_pos/features/catalog/domain/product.dart';

void main() {
  test('adding the same product twice updates count and total', () {
    const tea = Product(
      id: '1',
      title: 'Tea',
      price: 2000,
      subtitle: null,
      imageUrl: "",
    );
    final cubit = CartCubit()
      ..add(tea)
      ..add(tea);

    expect(cubit.state.count, 2);
    expect(cubit.state.total, 4000);
  });
}
