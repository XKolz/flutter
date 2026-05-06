import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:larder/data.dart';

class CartItem {
  final String id;
  final String name;
  final double price;
  final int qty;
  final String restaurantId;
  final String restaurantName;
  final String tone;
  final Map<String, dynamic>? customizations;

  const CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.qty,
    required this.restaurantId,
    required this.restaurantName,
    required this.tone,
    this.customizations,
  });

  CartItem copyWith({int? qty}) => CartItem(
    id: id, name: name, price: price,
    qty: qty ?? this.qty,
    restaurantId: restaurantId, restaurantName: restaurantName,
    tone: tone, customizations: customizations,
  );
}

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void add(CartItem item) => state = [...state, item];

  void updateQty(int index, int delta) {
    final next = [...state];
    final item = next[index];
    final newQty = item.qty + delta;
    if (newQty <= 0) {
      next.removeAt(index);
    } else {
      next[index] = item.copyWith(qty: newQty);
    }
    state = next;
  }

  void clear() => state = [];

  double get subtotal => state.fold(0.0, (s, i) => s + i.price * i.qty);
  int get count => state.fold(0, (s, i) => s + i.qty);
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>(
  (ref) => CartNotifier(),
);
