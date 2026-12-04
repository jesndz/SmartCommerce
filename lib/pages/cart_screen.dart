import 'package:flutter_test/flutter_test.dart';
import 'package:smartcommerce_finals/data/local_storage.dart';
import 'package:smartcommerce_finals/models/user_model.dart';

void main() {
  setUp(() {
    LocalData.clearCart();
    LocalData.logoutUser();
  });

  test('catalog contains 27 products with unique IDs', () {
    expect(LocalData.products.length, 27);
    expect(LocalData.products.map((product) => product.id).toSet().length, 27);
  });

  test('cart create, read, update, and delete respect product stock', () {
    final product = LocalData.products.first;

    expect(LocalData.addToCart(product, quantity: 2), isTrue);
    expect(LocalData.cart[product.id]?.quantity, 2);
    expect(LocalData.getCartItemCount(), 2);
    expect(LocalData.getCartTotal(), product.price * 2);

    expect(LocalData.addToCart(
      product,
      quantity: product.stockQuantity,
    ), isFalse);

    LocalData.updateQuantity(product.id, 3);
    expect(LocalData.cart[product.id]?.quantity, 3);

    LocalData.removeFromCart(product.id);
    expect(LocalData.cart.containsKey(product.id), isFalse);
  });

  test('cart quantity zero removes the entry', () {
    final product = LocalData.products.first;
    expect(LocalData.addToCart(product), isTrue);
    LocalData.updateQuantity(product.id, 0);
    expect(LocalData.cart.containsKey(product.id), isFalse);
  });

  test('registration rejects an email already in the user list', () {
    final existingEmail = LocalData.registeredUsers.first.email;
    final result = LocalData.registerUser(User(
      fullName: 'Duplicate User',
      email: existingEmail,
      password: 'example123',
    ));
    expect(result, isFalse);
  });

  test('login returns null for incorrect credentials', () {
    expect(LocalData.loginUser('unknown@example.com', 'wrong'), isNull);
  });
}
