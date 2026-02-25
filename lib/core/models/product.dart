class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? compareAtPrice;
  final String image;
  final List<String> images;
  final String category;
  final int stockQuantity;
  final double rating;
  final String? sku;
  final String? vendorName;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.compareAtPrice,
    required this.image,
    required this.images,
    required this.category,
    this.stockQuantity = 0,
    this.rating = 4.5,
    this.sku,
    this.vendorName,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    final List<String> imagesList =
        (json['images'] as List<dynamic>?)?.map((e) => e.toString()).toList() ??
        [];

    final categoryObj = json['categoryId'];
    final categoryName = categoryObj is Map
        ? categoryObj['name'] ?? ''
        : 'Uncategorized';

    final vendorObj = json['vendorId'];
    final vendorName = vendorObj is Map ? vendorObj['businessName'] : null;

    // Debug: Check raw description value from API
    print('🔍 Raw JSON description: "${json['description']}"');

    final product = Product(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '', // Default to empty if missing
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      compareAtPrice: (json['compareAtPrice'] as num?)?.toDouble(),
      image: imagesList.isNotEmpty ? imagesList.first : '',
      images: imagesList,
      category: categoryName,
      stockQuantity: json['stock'] ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 4.5,
      sku: json['sku'],
      vendorName: vendorName,
    );

    print('📝 Product: ${product.name}, Description: "${product.description}"');
    return product;
  }
}
