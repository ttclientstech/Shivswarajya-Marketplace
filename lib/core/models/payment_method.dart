class PaymentMethod {
  final String id;
  final String type; // 'Card' or 'UPI'
  final String title; // 'Visa **** 1234' or 'user@upi'
  final String subtitle; // 'Expires 12/26' or 'PhonePe'
  final String? bankName; // New field

  const PaymentMethod({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    this.bankName,
  });
}
