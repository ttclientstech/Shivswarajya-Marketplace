import 'package:equatable/equatable.dart';
import 'package:shivswarajya_marketplace/core/models/order.dart';
import 'package:shivswarajya_marketplace/core/models/shipping_address.dart';

enum CheckoutStatus { initial, loading, loaded, processing, success, failure }

class CheckoutState extends Equatable {
  final CheckoutStatus status;
  final List<ShippingAddress> addresses;
  final ShippingAddress? selectedAddress;
  final Order? placedOrder;
  final String errorMessage;

  const CheckoutState({
    this.status = CheckoutStatus.initial,
    this.addresses = const [],
    this.selectedAddress,
    this.placedOrder,
    this.errorMessage = '',
  });

  CheckoutState copyWith({
    CheckoutStatus? status,
    List<ShippingAddress>? addresses,
    ShippingAddress? selectedAddress,
    Order? placedOrder,
    String? errorMessage,
  }) {
    return CheckoutState(
      status: status ?? this.status,
      addresses: addresses ?? this.addresses,
      selectedAddress: selectedAddress ?? this.selectedAddress,
      placedOrder: placedOrder ?? this.placedOrder,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    addresses,
    selectedAddress,
    placedOrder,
    errorMessage,
  ];
}
