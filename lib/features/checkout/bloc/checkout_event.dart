import 'package:equatable/equatable.dart';
import 'package:shivswarajya_marketplace/core/models/shipping_address.dart';

abstract class CheckoutEvent extends Equatable {
  const CheckoutEvent();
  @override
  List<Object> get props => [];
}

class LoadCheckout extends CheckoutEvent {}

class SelectAddress extends CheckoutEvent {
  final ShippingAddress address;
  const SelectAddress(this.address);
  @override
  List<Object> get props => [address];
}

class PlaceOrderEvent extends CheckoutEvent {
  final String paymentMethod;
  const PlaceOrderEvent({required this.paymentMethod});
  @override
  List<Object> get props => [paymentMethod];
}
