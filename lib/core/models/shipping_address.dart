class ShippingAddress {
  final String? id;
  final String fullName;
  final String phone;
  final String pincode;
  final String state;
  final String city;
  final String? addressLine;
  final String? houseNo;
  final String? area;
  final String? label;
  final bool isDefault;
  final String? landmark;

  const ShippingAddress({
    this.id,
    required this.fullName,
    required this.phone,
    required this.pincode,
    required this.state,
    required this.city,
    this.addressLine,
    this.houseNo,
    this.area,
    this.label,
    this.isDefault = false,
    this.landmark,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) {
    return ShippingAddress(
      id: json['_id'],
      fullName: json['fullName'] ?? '',
      phone: json['phone'] ?? json['contactNumber'] ?? '',
      pincode: json['pincode'] ?? json['zipCode'] ?? '',
      state: json['state'] ?? '',
      city: json['city'] ?? '',
      addressLine: json['addressLine'],
      houseNo: json['houseNo'],
      area: json['area'],
      label: json['addressType'] ?? json['label'] ?? 'HOME',
      isDefault: json['isDefault'] ?? false,
      landmark: json['landmark'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phone': phone,
      'pincode': pincode,
      'state': state,
      'city': city,
      'addressLine': addressLine,
      'houseNo': houseNo,
      'area': area,
      'addressType': label,
      'isDefault': isDefault,
      'landmark': landmark,
    };
  }
}
