import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../models/coffee_model.dart';
import '../models/order_model.dart';

class OrderProvider extends ChangeNotifier {
  final List<OrderItem> _cartItems = [];
  final List<Order> _orderHistory = [];

  List<OrderItem> get cartItems => _cartItems;
  List<Order> get orderHistory => _orderHistory;
  int get cartItemCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  double get cartTotal => _cartItems.fold(0, (sum, item) => sum + item.totalPrice);

  void addToCart(Coffee coffee, {int quantity = 1, String? notes}) {
    final existingIndex = _cartItems.indexWhere((item) => item.coffee.id == coffee.id);
    
    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity += quantity;
    } else {
      _cartItems.add(OrderItem(coffee: coffee, quantity: quantity, notes: notes));
    }
    notifyListeners();
  }

  void removeFromCart(String coffeeId) {
    _cartItems.removeWhere((item) => item.coffee.id == coffeeId);
    notifyListeners();
  }

  void updateQuantity(String coffeeId, int newQuantity) {
    final index = _cartItems.indexWhere((item) => item.coffee.id == coffeeId);
    if (index >= 0) {
      if (newQuantity > 0) {
        _cartItems[index].quantity = newQuantity;
      } else {
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  void placeOrder() {
    if (_cartItems.isEmpty) return;
    
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: List.from(_cartItems),
      dateTime: DateTime.now(),
    );
    
    _orderHistory.add(order);
    _cartItems.clear();
    notifyListeners();
  }
}
