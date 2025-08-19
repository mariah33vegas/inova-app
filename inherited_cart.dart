import 'package:flutter/material.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  int qty;
  CartItem(this.product, this.qty);
}

class Cart extends InheritedWidget {
  final List<CartItem> items = [];

  Cart({super.key, required super.child});

  static Cart of(BuildContext context) {
    final Cart? c = context.dependOnInheritedWidgetOfExactType<Cart>();
    assert(c != null, 'Cart not found in context. Wrap MaterialApp with Cart.');
    return c!;
  }

  void add(Product p, int qty) {
    final idx = items.indexWhere((e) => e.product.id == p.id);
    if (idx >= 0) {
      items[idx].qty += qty;
    } else {
      items.add(CartItem(p, qty));
    }
  }

  void remove(int productId) {
    items.removeWhere((e) => e.product.id == productId);
  }

  @override
  bool updateShouldNotify(Cart oldWidget) => items != oldWidget.items;
}
