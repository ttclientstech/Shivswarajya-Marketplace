part of 'cart_bloc.dart';

enum CartStatus { initial, loading, success, failure }

class CartItem extends Equatable {
  final String id;
  final Product product;
  final int quantity;

  const CartItem({required this.id, required this.product, this.quantity = 1});

  CartItem copyWith({String? id, int? quantity}) {
    return CartItem(
      id: id ?? this.id,
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  List<Object> get props => [id, product, quantity];
}

class CartState extends Equatable {
  final CartStatus status;
  final List<CartItem> items;
  final String? errorMessage;

  const CartState({
    this.status = CartStatus.initial,
    this.items = const [],
    this.errorMessage,
  });

  double get totalAmount {
    return items.fold(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
  }

  CartState copyWith({
    CartStatus? status,
    List<CartItem>? items,
    String? errorMessage,
  }) {
    return CartState(
      status: status ?? this.status,
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, errorMessage];
}
