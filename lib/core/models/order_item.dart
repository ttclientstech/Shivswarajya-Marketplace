class OrderItem {
  final String productId;
  final String productName;
  final String vendorId;
  final double price;
  final int quantity;
  final double subtotal;
  final String status;
  final String?
  image; // Optional, might be needed for UI if available or fetched separately

  OrderItem copyWith({
    String? productId,
    String? productName,
    String? vendorId,
    double? price,
    int? quantity,
    double? subtotal,
    String? status,
    String? image,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      vendorId: vendorId ?? this.vendorId,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      subtotal: subtotal ?? this.subtotal,
      status: status ?? this.status,
      image: image ?? this.image,
    );
  }

  const OrderItem({
    required this.productId,
    required this.productName,
    required this.vendorId,
    required this.price,
    required this.quantity,
    required this.subtotal,
    required this.status,
    this.image,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    print('📦 OrderItem JSON: $json'); // Debug print

    // Helper to extract image from various possible locations
    String? extractImage() {
      if (json['image'] != null && json['image'].toString().isNotEmpty) {
        return json['image'];
      }
      if (json['productImage'] != null &&
          json['productImage'].toString().isNotEmpty) {
        return json['productImage'];
      }
      // Check for nested product object
      if (json['productId'] is Map) {
        final product = json['productId'];
        if (product['image'] != null) return product['image'];
        if (product['images'] != null &&
            (product['images'] as List).isNotEmpty) {
          return (product['images'] as List).first;
        }
      }
      return null;
    }

    return OrderItem(
      productId: json['productId'] is Map
          ? json['productId']['_id'] ?? ''
          : json['productId'] ?? '',
      productName: json['productName'] ?? 'Unknown Product',
      vendorId: json['vendorId'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      quantity: json['quantity'] ?? 0,
      subtotal: (json['subtotal'] ?? 0).toDouble(),
      status: json['status'] ?? 'PENDING',
      image: extractImage(),
    );
  }
}
