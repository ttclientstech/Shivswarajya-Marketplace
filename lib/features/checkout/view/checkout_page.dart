import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/models/shipping_address.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:shivswarajya_marketplace/features/cart/bloc/cart_bloc.dart';
import 'package:shivswarajya_marketplace/features/checkout/bloc/checkout_bloc.dart';
import 'package:shivswarajya_marketplace/features/checkout/bloc/checkout_event.dart';
import 'package:shivswarajya_marketplace/features/checkout/bloc/checkout_state.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';
import 'package:shivswarajya_marketplace/features/checkout/view/payment_page.dart';

class CheckoutPage extends StatelessWidget {
  final ShippingAddress address;

  const CheckoutPage({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CheckoutBloc(authRepository: context.read<AuthRepository>())
            ..add(SelectAddress(address)), // Initialize with selected address
      child: BlocBuilder<CheckoutBloc, CheckoutState>(
        builder: (context, state) {
          final cartState = context.read<CartBloc>().state;
          // If cart is empty (e.g. after clearing), handling it might be needed,
          // but normally check is done before entering.

          final subtotal = cartState.totalAmount;
          // Assuming tax is not calculated in API yet or handled by backend,
          // but based on previous code, let's keep it or just show total.
          // API response prompt shows 'subtotal' and 'totalAmount'.
          // Let's assume for now we send what's in cart or just calculate basic total.
          // The API doesn't seem to take amounts from frontend, it calculates them.
          // We strictly display what we expect.

          // However, for verify visual layout, let's stick to what was there:
          // final tax = subtotal * 0.18; // 18% GST
          // final total = subtotal + tax;

          return Scaffold(
            appBar: AppBar(
              title: const Text('Checkout'),
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              elevation: 0,
            ),
            body: state.status == CheckoutStatus.processing
                ? const Center(child: CircularProgressIndicator())
                : Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Order Summary',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Address Display
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_outlined,
                                    size: 16,
                                    color: AppTheme.primaryColor,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Delivering to ${address.label}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${address.addressLine ?? ''}, ${address.city} - ${address.pincode}',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey[700],
                                ),
                              ),
                              Text(
                                'Contact: ${address.phone}',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // List of items
                        Expanded(
                          child: ListView.builder(
                            itemCount: cartState.items.length,
                            itemBuilder: (context, index) {
                              final item = cartState.items[index];
                              return ListTile(
                                title: Text(item.product.name),
                                subtitle: Text('Qty: ${item.quantity}'),
                                trailing: Text(
                                  '₹${(item.product.price * item.quantity).toStringAsFixed(2)}',
                                ),
                              );
                            },
                          ),
                        ),

                        const Divider(thickness: 1),
                        const SizedBox(height: 10),

                        // Bill Details
                        _buildRow(
                          'Subtotal',
                          '₹${subtotal.toStringAsFixed(2)}',
                        ),
                        // Tax removed as per request
                        _buildRow('Delivery', 'Free'),
                        const SizedBox(height: 10),
                        const Divider(thickness: 1),
                        const SizedBox(height: 10),
                        _buildRow(
                          'Total Amount',
                          '₹${subtotal.toStringAsFixed(2)}', // Use subtotal as total for now
                          isBold: true,
                        ),

                        const SizedBox(height: 30),

                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) {
                                    // Pass the Bloc to the next page
                                    return BlocProvider.value(
                                      value: context.read<CheckoutBloc>(),
                                      child: const PaymentPage(),
                                    );
                                  },
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Proceed to Payment',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? Colors.black : Colors.grey[700],
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
              color: isBold ? AppTheme.primaryColor : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
