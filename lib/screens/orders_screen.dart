import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../models/order_model.dart';
import '../providers/order_provider.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart & Orders'),
      ),
      body: Consumer<OrderProvider>(
        builder: (context, orderProvider, _) {
          return Column(
            children: [
              // Current Cart Section
              if (orderProvider.cartItems.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Your Cart',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      Text(
                        'Total: \$${orderProvider.cartTotal.toStringAsFixed(2)}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: orderProvider.cartItems.length,
                    itemBuilder: (context, index) {
                      final item = orderProvider.cartItems[index];
                      return ListTile(
                        leading: Image.asset(
                          item.coffee.imagePath,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const Icon(Icons.coffee),
                        ),
                        title: Text(item.coffee.name),
                        subtitle: Text('Quantity: ${item.quantity}'),
                        trailing: Text(
                          '\$${(item.coffee.price * item.quantity).toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        if (orderProvider.cartItems.isNotEmpty) {
                          orderProvider.placeOrder();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Order placed successfully!'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                      child: const Text('Place Order'),
                    ),
                  ),
                ),
                const Divider(),
              ],
              // Order History Section
              Expanded(
                child: orderProvider.orderHistory.isEmpty
                    ? const Center(
                        child: Text('No order history yet!'),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Text(
                              'Order History',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Expanded(
                            child: ListView.builder(
                              itemCount: orderProvider.orderHistory.length,
                              itemBuilder: (context, index) {
                                final order = orderProvider.orderHistory[index];
                                return OrderCard(order: order);
                              },
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  final Order order;
  final dateFormat = DateFormat('MMM d, y - hh:mm a');

  OrderCard({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: ExpansionTile(
        title: Text(
          'Order #${order.id.substring(order.id.length - 6)}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          dateFormat.format(order.dateTime),
          style: TextStyle(color: Colors.grey[600]),
        ),
        trailing: Text(
          '\$${order.totalAmount.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        children: [
          const Divider(height: 1, thickness: 1),
          ...order.items.map((item) => ListTile(
                leading: Image.asset(
                  item.coffee.imagePath,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 50,
                    height: 50,
                    color: Colors.grey[300],
                    child: const Icon(Icons.coffee, color: Colors.grey),
                  ),
                ),
                title: Text(item.coffee.name),
                subtitle: Text('Qty: ${item.quantity}'),
                trailing: Text(
                  '\$${(item.coffee.price * item.quantity).toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              )),
          if (order.items.any((item) => item.notes?.isNotEmpty ?? false))
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Special Instructions:',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ...order.items
                      .where((item) => item.notes?.isNotEmpty ?? false)
                      .map(
                        (item) => Text('- ${item.coffee.name}: ${item.notes}'),
                      )
                      .toList(),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
