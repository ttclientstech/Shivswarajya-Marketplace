import 'package:flutter/material.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:shivswarajya_marketplace/core/data/mock_data.dart';
import 'package:shivswarajya_marketplace/core/models/product.dart';
import 'package:shivswarajya_marketplace/features/cart/view/product_details_page.dart';

class ProductSearchDelegate extends SearchDelegate {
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
    final results = MockData.products
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return _buildProductList(results);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final results = MockData.products
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    return _buildProductList(results);
  }

  Widget _buildProductList(List<Product> results) {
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
              child: Image.asset(product.image, fit: BoxFit.cover),
            ),
          ),
          title: Text(product.name),
          subtitle: Text(
            '₹${product.price}',
            style: const TextStyle(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetailsPage(product: product),
              ),
            );
          },
        );
      },
    );
  }
}
