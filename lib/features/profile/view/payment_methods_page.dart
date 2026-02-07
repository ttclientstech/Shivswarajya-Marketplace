import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/models/payment_method.dart';
import 'package:shivswarajya_marketplace/core/theme/app_theme.dart';
import 'package:shivswarajya_marketplace/core/utils/input_formatters.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/payment_bloc.dart';

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Methods'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: BlocBuilder<PaymentBloc, PaymentState>(
        builder: (context, state) {
          return Column(
            children: [
              // Add Buttons
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.credit_card),
                        label: const Text('Add Card'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () => _showAddCardDialog(context),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.qr_code),
                        label: const Text('Add UPI'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () => _showAddUpiDialog(context),
                      ),
                    ),
                  ],
                ),
              ),

              const Divider(),

              // List
              Expanded(
                child: state.methods.isEmpty
                    ? const Center(child: Text('No payment methods added.'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: state.methods.length,
                        itemBuilder: (context, index) {
                          final method = state.methods[index];
                          return Card(
                            elevation: 2,
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              leading: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    method.type == 'Card'
                                        ? Icons.credit_card
                                        : Icons.mobile_friendly,
                                    color: AppTheme.primaryColor,
                                    size: 28,
                                  ),
                                  if (method.bankName != null) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      method.bankName!,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              title: Text(
                                method.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              subtitle: Text(method.subtitle),
                              trailing: IconButton(
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: Colors.red,
                                ),
                                onPressed: () {
                                  context.read<PaymentBloc>().add(
                                    DeletePaymentMethod(method.id),
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showAddCardDialog(BuildContext context) {
    final numberController = TextEditingController();
    final expiryController = TextEditingController();
    final bankController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add New Card'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: bankController,
              decoration: const InputDecoration(
                labelText: 'Bank Name',
                hintText: 'e.g. HDFC',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: numberController,
              decoration: const InputDecoration(
                labelText: 'Card Number',
                hintText: 'XXXX XXXX XXXX 1234',
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(16),
                CardNumberFormatter(),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: expiryController,
              decoration: const InputDecoration(
                labelText: 'Expiry Date',
                hintText: 'MM/YY',
              ),
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(4),
                CardExpiryFormatter(),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (numberController.text.isNotEmpty) {
                final rawNumber = numberController.text.replaceAll(' ', '');
                final last4 = rawNumber.length > 4
                    ? rawNumber.substring(rawNumber.length - 4)
                    : rawNumber;

                final method = PaymentMethod(
                  id: DateTime.now().toString(),
                  type: 'Card',
                  title: 'Card ending in $last4',
                  subtitle: 'Expires ${expiryController.text}',
                  bankName: bankController.text.isNotEmpty
                      ? bankController.text
                      : null,
                );
                context.read<PaymentBloc>().add(AddPaymentMethod(method));
                Navigator.pop(ctx);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showAddUpiDialog(BuildContext context) {
    final upiController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add UPI ID'),
        content: TextField(
          controller: upiController,
          decoration: const InputDecoration(
            labelText: 'UPI ID',
            hintText: 'user@bank',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (upiController.text.isNotEmpty) {
                final method = PaymentMethod(
                  id: DateTime.now().toString(),
                  type: 'UPI',
                  title: upiController.text,
                  subtitle: 'Verified UPI ID',
                );
                context.read<PaymentBloc>().add(AddPaymentMethod(method));
                Navigator.pop(ctx);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
