import 'package:flutter/material.dart';
import 'package:home_decore_app/model/cart_item_model.dart';
import 'package:home_decore_app/model/furniture_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  void addToCart(FurnitureModel furniture) {
    // Check if already in cart
    final index = _items.indexWhere((i) => i.furniture.id == furniture.id);
    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(furniture: furniture));
    }
    notifyListeners();
  }

  void removeFromCart(int id) {
    _items.removeWhere((i) => i.furniture.id == id);
    notifyListeners();
  }

  void updateQuantity(int id, int delta) {
    final index = _items.indexWhere((i) => i.furniture.id == id);
    if (index != -1) {
      _items[index].quantity += delta;
      if (_items[index].quantity <= 0) {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  double get subtotal {
    double total = 0;
    for (var item in _items) {
      total += item.furniture.price * item.quantity;
    }
    return total;
  }

  double get shippingFee => _items.isEmpty ? 0 : 5.0; // Minimal fee per Figma

  double get total => subtotal + shippingFee;

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
