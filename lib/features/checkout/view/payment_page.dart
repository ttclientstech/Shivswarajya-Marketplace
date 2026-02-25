import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:shivswarajya_marketplace/features/cart/bloc/cart_bloc.dart';
import 'package:shivswarajya_marketplace/features/checkout/bloc/checkout_bloc.dart';
import 'package:shivswarajya_marketplace/features/checkout/bloc/checkout_event.dart';
import 'package:shivswarajya_marketplace/features/checkout/bloc/checkout_state.dart';
import 'package:shivswarajya_marketplace/features/checkout/view/order_success_page.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String _selectedMethod = 'COD';

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutBloc, CheckoutState>(
      listener: (context, state) {
        if (state.status == CheckoutStatus.success &&
            state.placedOrder != null) {
          context.read<CartBloc>().add(ClearCart());
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (_) =>
                  OrderSuccessPage(orderId: state.placedOrder!.orderNumber),
            ),
            (route) => false,
          );
        } else if (state.status == CheckoutStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Payment'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        body: BlocBuilder<CheckoutBloc, CheckoutState>(
          builder: (context, state) {
            if (state.status == CheckoutStatus.processing) {
              return const Center(child: CircularProgressIndicator());
            }

            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Select Payment Method',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  _buildPaymentOption(
                    'UPI',
                    Icons.qr_code,
                    isEnabled: false,
                    subtitle: 'Coming Soon',
                  ),
                  const SizedBox(height: 12),
                  _buildPaymentOption(
                    'Credit/Debit Card',
                    Icons.credit_card,
                    isEnabled: false,
                    subtitle: 'Coming Soon',
                  ),
                  const SizedBox(height: 12),
                  _buildPaymentOption(
                    'Cash on Delivery',
                    Icons.money,
                    value: 'COD',
                    isEnabled: true,
                  ),
                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<CheckoutBloc>().add(
                          const PlaceOrderEvent(paymentMethod: 'COD'),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Confirm Order',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPaymentOption(
    String title,
    IconData icon, {
    String? value,
    bool isEnabled = true,
    String? subtitle,
  }) {
    final isSelected = _selectedMethod == value;
    return Opacity(
      opacity: isEnabled ? 1.0 : 0.5,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: ListTile(
          leading: Icon(
            icon,
            color: isSelected ? AppTheme.primaryColor : Colors.grey[600],
          ),
          title: Text(
            title,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          subtitle: subtitle != null
              ? Text(subtitle, style: const TextStyle(fontSize: 12))
              : null,
          trailing: isEnabled
              ? Radio<String>(
                  value: value ?? '',
                  groupValue: _selectedMethod,
                  activeColor: AppTheme.primaryColor,
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _selectedMethod = val;
                      });
                    }
                  },
                )
              : null,
          onTap: isEnabled
              ? () {
                  if (value != null) {
                    setState(() {
                      _selectedMethod = value;
                    });
                  }
                }
              : null,
        ),
      ),
    );
  }
}
