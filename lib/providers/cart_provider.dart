import 'package:flutter/material.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _cart = [];

  List<Product> get cart => _cart;

  void addToCart(Product product) {
    // Si el producto ya está, aumenta cantidad
    int index = _cart.indexWhere((item) => item.name == product.name);
    if (index >= 0) {
      _cart[index].quantity++;
    } else {
      _cart.add(product);
    }
    notifyListeners();
  }

  int get totalItems => _cart.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _cart.fold(0, (sum, item) => sum + (item.price * item.quantity));
}
