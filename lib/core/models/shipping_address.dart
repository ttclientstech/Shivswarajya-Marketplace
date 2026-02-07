class ShippingAddress {
  final String id;
  final String label; // Home, Work, etc.
  final String addressLine;
  final String city;
  final String zipCode;
  final String? landmark;
  final String contactNumber;

  const ShippingAddress({
    required this.id,
    required this.label,
    required this.addressLine,
    required this.city,
    required this.zipCode,
    this.landmark,
    required this.contactNumber,
  });
}
