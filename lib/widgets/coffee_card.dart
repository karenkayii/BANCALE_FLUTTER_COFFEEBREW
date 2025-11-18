import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/coffee_model.dart';
import '../screens/coffee_detail_screen.dart';

class CoffeeCard extends StatelessWidget {
  final Coffee coffee;

  const CoffeeCard({
    super.key,
    required this.coffee,
  });

  @override
  Widget build(BuildContext context) {
    // ===== REQUIREMENT: Card widgets =====
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 2.0,
      child: InkWell(
        onTap: () {
          // Navigate to coffee detail screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CoffeeDetailScreen(coffee: coffee),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Coffee image
              Hero(
                tag: 'coffee-${coffee.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    coffee.imagePath,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 100,
                      height: 100,
                      color: Colors.grey[300],
                      child: const Icon(Icons.coffee, size: 40, color: Colors.grey),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16.0),
              // Coffee details
              // ===== REQUIREMENT: Expanded Widget =====
              Expanded(
                // ===== REQUIREMENT: Rows and Columns =====
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ===== REQUIREMENT: Fonts, Colors =====
                    // ===== REQUIREMENT: Fonts, Colors =====
                    Text(
                      coffee.name,
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    // ===== REQUIREMENT: Colors =====
                    // ===== REQUIREMENT: Colors =====
                    Text(
                      '\$${coffee.price.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 16.0,
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      coffee.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14.0,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
