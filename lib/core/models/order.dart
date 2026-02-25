import 'package:shivswarajya_marketplace/core/models/order_item.dart';
import 'package:shivswarajya_marketplace/core/models/shipping_address.dart';

class Order {
  final String id;
  final String orderNumber;
  final String customerId;
  final DateTime date;
  final List<OrderItem> items;
  final double totalAmount;
  final String status;
  final String paymentMethod;
  final String paymentStatus;
  final ShippingAddress? shippingAddress;

  const Order({
    required this.id,
    required this.orderNumber,
    required this.customerId,
    required this.date,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    this.shippingAddress,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['_id'] ?? '',
      orderNumber: json['orderNumber'] ?? '',
      customerId: json['customerId'] ?? '',
      date: json['createdAt'] != null
          ? DateTime.parse(
              json['createdAt'],
            ).add(const Duration(hours: 5, minutes: 30))
          : DateTime.now(),
      items:
          (json['items'] as List<dynamic>?)
              ?.map((item) => OrderItem.fromJson(item))
              .toList() ??
          [],
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      status: json['orderStatus'] ?? 'PENDING',
      paymentMethod: json['paymentMethod'] ?? '',
      paymentStatus: json['paymentStatus'] ?? 'PENDING',
      shippingAddress: json['shippingAddress'] != null
          ? ShippingAddress.fromJson(json['shippingAddress'])
          : null,
    );
  }
}
