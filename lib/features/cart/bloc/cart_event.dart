part of 'cart_bloc.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object> get props => [];
}

class LoadCart extends CartEvent {}

class AddToCart extends CartEvent {
  final Product product;
  final int quantity;
  const AddToCart(this.product, {this.quantity = 1});
  @override
  List<Object> get props => [product, quantity];
}

class RemoveFromCart extends CartEvent {
  final Product product;
  const RemoveFromCart(this.product);
  @override
  List<Object> get props => [product];
}

class IncrementQuantity extends CartEvent {
  final Product product;
  const IncrementQuantity(this.product);
  @override
  List<Object> get props => [product];
}

class DecrementQuantity extends CartEvent {
  final Product product;
  const DecrementQuantity(this.product);
  @override
  List<Object> get props => [product];
}

class ClearCart extends CartEvent {}
