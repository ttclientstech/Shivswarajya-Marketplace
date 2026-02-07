import 'package:flutter/material.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';

class ProductSearchDelegate extends SearchDelegate {
  final List<Map<String, String>> products = [
    {
      'image': 'assets/images/sneakers.png',
      'name': 'Sneakers',
      'price': '₹2,499',
    },
    {
      'image': 'assets/images/earbuds.png',
      'name': 'Earbuds',
      'price': '₹1,299',
    },
    {
      'image': 'assets/images/watch.png',
      'name': 'Smart Watch',
      'price': '₹3,999',
    },
    {
      'image': 'assets/images/backpack.png',
      'name': 'Backpack',
      'price': '₹999',
    },
  ];

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },
        icon: const Icon(Icons.clear),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final results = products
        .where((p) => p['name']!.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return _buildProductList(results);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final results = products
        .where((p) => p['name']!.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return _buildProductList(results);
  }

  Widget _buildProductList(List<Map<String, String>> results) {
    if (results.isEmpty) {
      return const Center(child: Text('No products found.'));
    }
    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final product = results[index];
        return ListTile(
          leading: SizedBox(
            width: 50,
            height: 50,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(product['image']!, fit: BoxFit.cover),
            ),
          ),
          title: Text(product['name']!),
          subtitle: Text(
            product['price']!,
            style: const TextStyle(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          onTap: () {
            // Navigate to product details or handle selection
          },
        );
      },
    );
  }
}
