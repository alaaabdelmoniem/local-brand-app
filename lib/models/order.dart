import 'product.dart';

enum OrderStatus { pending, shipped, delivered, cancelled }

class OrderItem {
  final Product product;
  final String size;
  final String color;
  final int quantity;

  OrderItem({
    required this.product,
    required this.size,
    required this.color,
    required this.quantity,
  });
}

class Order {
  final String id;
  final DateTime date;
  final OrderStatus status;
  final List<OrderItem> items;
  final double total;
  final String customerName;

  Order({
    required this.id,
    required this.date,
    required this.status,
    required this.items,
    required this.total,
    this.customerName = '',
  });
}
