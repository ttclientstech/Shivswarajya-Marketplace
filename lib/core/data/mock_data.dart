import 'package:shivswarajya_marketplace/core/models/product.dart';

class MockData {
  static final List<Product> products = [
    // Fashion
    const Product(
      id: 'f1',
      name: 'Casual Cotton Shirt',
      description:
          'Premium quality cotton shirt for casual wear. Breathable fabric and comfortable fit.',
      price: 599,
      image: 'assets/images/shirt.png',
      category: 'Fashion',
    ),
    const Product(
      id: 'f2',
      name: 'Denim Jeans',
      description:
          'Classic blue denim jeans with a slim fit style. Durable and stylish.',
      price: 1299,
      image: 'assets/images/fashion_jeans.png',
      category: 'Fashion',
    ),

    // Electronics (Was Mobiles)
    const Product(
      id: 'm1',
      name: 'Smartphone X Pro',
      description:
          'Latest flagship smartphone with 108MP camera and 5000mAh battery.',
      price: 45999,
      image: 'assets/images/watch.png', // Temporary placeholder
      category: 'Electronics',
    ),
    const Product(
      id: 'm2',
      name: 'Budget King 5G',
      description:
          'Affordable 5G smartphone with 90Hz display and dual speakers.',
      price: 12999,
      image: 'assets/images/watch.png', // Temporary placeholder
      category: 'Electronics',
    ),

    // Home
    const Product(
      id: 'h1',
      name: 'Smart LED Bulb',
      description:
          'WiFi enabled RGB LED bulb controlled via app. 16 million colors.',
      price: 399,
      image: 'assets/images/home_smart_bulb.png',
      category: 'Home',
    ),
    const Product(
      id: 'h2',
      name: 'Cotton Bedsheet',
      description:
          'Double bed cotton bedsheet with 2 pillow covers. Floral print.',
      price: 899,
      image: 'assets/images/home_bedsheet.png',
      category: 'Home',
    ),

    // Beauty
    const Product(
      id: 'b1',
      name: 'Moisturizing Cream',
      description:
          '24hr hydration cream with Vitamin E. Suitable for all skin types.',
      price: 299,
      image: 'assets/images/earbuds.png', // Placeholder
      category: 'Beauty',
    ),
    const Product(
      id: 'b2',
      name: 'Matte Lipstick',
      description: 'Long-lasting matte lipstick in ruby red shade.',
      price: 499,
      image: 'assets/images/earbuds.png', // Placeholder
      category: 'Beauty',
    ),

    // Sports
    const Product(
      id: 's1',
      name: 'Running Shoes',
      description: 'Lightweight running shoes with memory foam insole.',
      price: 2499,
      image: 'assets/images/sneakers.png',
      category: 'Sports',
    ),
    const Product(
      id: 's2',
      name: 'Yoga Mat',
      description:
          'Anti-slip yoga mat with 6mm thickness. Eco-friendly material.',
      price: 699,
      image: 'assets/images/backpack.png', // Placeholder reuse
      category: 'Sports',
    ),

    // Toys
    const Product(
      id: 't1',
      name: 'RC Racing Car',
      description:
          'High speed remote control racing car. Rechargeable battery included.',
      price: 1499,
      image: 'assets/images/toy_rc_car.png',
      category: 'Toys',
    ),
    const Product(
      id: 't2',
      name: 'Plush Teddy Bear',
      description: 'Soft and cuddly brown teddy bear. Perfect gift for kids.',
      price: 799,
      image: 'assets/images/toy_teddy_bear.png',
      category: 'Toys',
    ),

    // Books
    const Product(
      id: 'bk1',
      name: 'The Dream Weaver',
      description: 'A bestselling fiction novel about magic and dreams.',
      price: 399,
      image: 'assets/images/book_fiction.png',
      category: 'Books',
    ),
    const Product(
      id: 'bk2',
      name: 'World History',
      description: 'Comprehensive guide to world history. Hardcover edition.',
      price: 899,
      image: 'assets/images/book_history.png',
      category: 'Books',
    ),

    // Auto
    const Product(
      id: 'a1',
      name: 'Motorcycle Helmet',
      description:
          'DOT certified safety helmet with clear visor. Matte black finish.',
      price: 1299,
      image: 'assets/images/auto_helmet.png',
      category: 'Auto',
    ),
    const Product(
      id: 'a2',
      name: 'Premium Car Wax',
      description:
          'Long-lasting car wax for a showroom shine. Includes applicator pad.',
      price: 450,
      image: 'assets/images/auto_car_wax.png',
      category: 'Auto',
    ),
  ];

  static List<Product> getByCategory(String category) {
    return products.where((p) => p.category == category).toList();
  }
}
