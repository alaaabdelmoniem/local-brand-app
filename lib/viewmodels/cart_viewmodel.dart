import 'package:flutter/material.dart';
import '../models/order.dart';
import '../models/notification.model.dart';
import 'notification_viewmodel.dart';

class CartViewModel extends ChangeNotifier {
  final List<OrderItem> _items = [];

  List<OrderItem> get items => _items;

  double get subtotal {
    return _items.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  }

  double get shipping => 0.0; // Free

  double get total => subtotal + shipping;

  void addToCart(OrderItem item) {
    _items.add(item);
    notifyListeners();
  }

  void removeFromCart(OrderItem item) {
    _items.remove(item);
    notifyListeners();
  }

  void incrementQuantity(OrderItem item) {
    // In a real app we'd update the item or find by id.
    final index = _items.indexOf(item);
    if (index != -1) {
      final old = _items[index];
      _items[index] = OrderItem(
        product: old.product,
        size: old.size,
        color: old.color,
        quantity: old.quantity + 1,
      );
      notifyListeners();
    }
  }

  void decrementQuantity(OrderItem item) {
    final index = _items.indexOf(item);
    if (index != -1) {
      final old = _items[index];
      if (old.quantity > 1) {
        _items[index] = OrderItem(
          product: old.product,
          size: old.size,
          color: old.color,
          quantity: old.quantity - 1,
        );
      } else {
        _items.removeAt(index);
      }
      notifyListeners();
    }
  }

  void checkout(NotificationViewModel notificationVM) {
    if (_items.isEmpty) return;

    // Simulate sending notification to brand owner
    notificationVM.addNotification(AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'New Order Received! 🛍',
      body: 'Someone just bought ${_items.length} items from your store.',
      timestamp: DateTime.now(),
      type: NotificationType.order,
    ));

    _items.clear();
    notifyListeners();
  }
}
