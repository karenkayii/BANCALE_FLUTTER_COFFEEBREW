import 'coffee_model.dart';

class OrderItem {
  final Coffee coffee;
  int quantity;
  String? notes;

  OrderItem({
    required this.coffee,
    this.quantity = 1,
    this.notes,
  });

  double get totalPrice => coffee.price * quantity;

  // Convert OrderItem to a Map
  Map<String, dynamic> toMap() {
    return {
      'coffeeId': coffee.id,
      'quantity': quantity,
      'notes': notes,
    };
  }
}

class Order {
  final String id;
  final List<OrderItem> items;
  final DateTime dateTime;
  final String? userId;
  double get totalAmount => items.fold(0, (sum, item) => sum + item.totalPrice);

  Order({
    required this.id,
    required this.items,
    required this.dateTime,
    this.userId,
  });

  // Convert Order to a Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'items': items.map((item) => item.toMap()).toList(),
      'dateTime': dateTime.toIso8601String(),
      'userId': userId,
    };
  }
}
