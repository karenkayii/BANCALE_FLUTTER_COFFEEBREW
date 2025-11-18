class Coffee {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imagePath;
  final String type;

  Coffee({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
    this.type = 'Coffee',
  });
}

// Sample coffee data
List<Coffee> coffees = [
  Coffee(
    id: '1',
    name: 'Espresso',
    description: 'Strong black coffee made by forcing steam through ground coffee beans.',
    price: 2.99,
    imagePath: 'assets/images/coffee1.jpg',
  ),
  Coffee(
    id: '2',
    name: 'Cappuccino',
    description: 'Espresso with hot milk, topped with a milk foam and chocolate powder.',
    price: 3.99,
    imagePath: 'assets/images/coffee2.jpg',
  ),
  Coffee(
    id: '3',
    name: 'Latte',
    description: 'Espresso with a lot of steamed milk and a small amount of foam.',
    price: 4.29,
    imagePath: 'assets/images/coffee3.jpg',
  ),
  Coffee(
    id: '4',
    name: 'Americano',
    description: 'Espresso shots topped with hot water to create a similar strength to brewed coffee.',
    price: 3.49,
    imagePath: 'assets/images/coffee4.JPG',
  ),
  Coffee(
    id: '5',
    name: 'Mocha',
    description: 'Espresso with chocolate syrup, steamed milk, and whipped cream.',
    price: 4.49,
    imagePath: 'assets/images/coffee5.jpg',
  ),
];
