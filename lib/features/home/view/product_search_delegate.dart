import 'package:flutter/material.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/widgets/custom_image_view.dart';
import 'package:shivswarajya_marketplace/features/categories/bloc/product/product_bloc.dart';
import 'package:shivswarajya_marketplace/core/models/product.dart';
import 'package:shivswarajya_marketplace/features/cart/view/product_details_page.dart';

class ProductSearchDelegate extends SearchDelegate {
  final ProductBloc productBloc = ProductBloc(); // Create a new bloc instance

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
    // Require at least 3 characters before searching
    if (query.length < 3) {
      return const Center(
        child: Text(
          'Please enter at least 3 characters to search',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    productBloc.add(SearchProducts(query));
    return BlocProvider.value(
      value: productBloc,
      child: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductError) {
            return Center(child: Text('Error: ${state.message}'));
          } else if (state is ProductLoaded) {
            return _buildProductList(state.products);
          }
          return const Center(child: Text('Search for products'));
        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return const Center(
        child: Text('Type to search', style: TextStyle(color: Colors.grey)),
      );
    }

    // Require at least 3 characters before searching
    if (query.length < 3) {
      return Center(
        child: Text(
          'Type at least ${3 - query.length} more character${3 - query.length > 1 ? 's' : ''}',
          style: const TextStyle(color: Colors.grey),
        ),
      );
    }

    // Trigger search
    productBloc.add(SearchProducts(query));
    return BlocProvider.value(
      value: productBloc,
      child: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductError) {
            return const SizedBox.shrink();
          } else if (state is ProductLoaded) {
            return _buildProductList(state.products);
          }
          return const SizedBox.shrink();
        },
      ),
    );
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
              child: CustomImageView(
                imagePath: product.image,
                fit: BoxFit.cover,
                width: 50,
                height: 50,
              ),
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
