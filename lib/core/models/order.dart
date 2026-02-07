import 'package:shivswarajya_marketplace/features/cart/bloc/cart_bloc.dart';

class Order {
  final String id;
  final DateTime date;
  final List<CartItem> items;
  final double totalAmount;

  const Order({
    required this.id,
    required this.date,
    required this.items,
    required this.totalAmount,
  });
}
