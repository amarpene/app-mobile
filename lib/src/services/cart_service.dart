import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class CartService {
  CartService._();
  static final CartService instance = CartService._();

  final ValueNotifier<List<CartItem>> items = ValueNotifier([]);

  void addProduct(Product product) {
    final current = List<CartItem>.from(items.value);
    final existingIndex = current.indexWhere((item) => item.product.id == product.id);
    if (existingIndex >= 0) {
      current[existingIndex] = current[existingIndex].copyWith(quantity: current[existingIndex].quantity + 1);
    } else {
      current.add(CartItem(product: product, quantity: 1));
    }
    items.value = current;
  }

  void removeProduct(Product product) {
    final current = items.value.where((item) => item.product.id != product.id).toList();
    items.value = current;
  }

  void updateQuantity(Product product, int quantity) {
    final current = List<CartItem>.from(items.value);
    final index = current.indexWhere((item) => item.product.id == product.id);
    if (index >= 0) {
      if (quantity <= 0) {
        current.removeAt(index);
      } else {
        current[index] = current[index].copyWith(quantity: quantity);
      }
    }
    items.value = current;
  }

  void clear() {
    items.value = [];
  }

  int get totalItems => items.value.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => items.value.fold(
        0,
        (sum, item) => sum + item.product.price * item.quantity,
      );
}
