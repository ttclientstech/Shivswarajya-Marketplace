import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/models/product.dart';

// --- Events ---
abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object> get props => [];
}

class AddToCart extends CartEvent {
  final Product product;
  const AddToCart(this.product);
  @override
  List<Object> get props => [product];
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

// --- State ---
class CartItem extends Equatable {
  final Product product;
  final int quantity;

  const CartItem({required this.product, this.quantity = 1});

  CartItem copyWith({int? quantity}) {
    return CartItem(product: product, quantity: quantity ?? this.quantity);
  }

  @override
  List<Object> get props => [product, quantity];
}

class CartState extends Equatable {
  final List<CartItem> items;

  const CartState({this.items = const []});

  double get totalAmount {
    return items.fold(
      0,
      (sum, item) => sum + (item.product.price * item.quantity),
    );
  }

  @override
  List<Object> get props => [items];
}

// --- Bloc ---
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<IncrementQuantity>(_onIncrementQuantity);
    on<DecrementQuantity>(_onDecrementQuantity);
    on<ClearCart>((event, emit) => emit(const CartState(items: [])));
  }

  void _onAddToCart(AddToCart event, Emitter<CartState> emit) {
    final existingIndex = state.items.indexWhere(
      (i) => i.product.id == event.product.id,
    );
    if (existingIndex >= 0) {
      // Already in cart, increment quantity
      final newItems = List<CartItem>.from(state.items);
      newItems[existingIndex] = newItems[existingIndex].copyWith(
        quantity: newItems[existingIndex].quantity + 1,
      );
      emit(CartState(items: newItems));
    } else {
      // Add new item
      emit(
        CartState(
          items: [
            ...state.items,
            CartItem(product: event.product),
          ],
        ),
      );
    }
  }

  void _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    emit(
      CartState(
        items: state.items
            .where((i) => i.product.id != event.product.id)
            .toList(),
      ),
    );
  }

  void _onIncrementQuantity(IncrementQuantity event, Emitter<CartState> emit) {
    final index = state.items.indexWhere(
      (i) => i.product.id == event.product.id,
    );
    if (index >= 0) {
      final newItems = List<CartItem>.from(state.items);
      newItems[index] = newItems[index].copyWith(
        quantity: newItems[index].quantity + 1,
      );
      emit(CartState(items: newItems));
    }
  }

  void _onDecrementQuantity(DecrementQuantity event, Emitter<CartState> emit) {
    final index = state.items.indexWhere(
      (i) => i.product.id == event.product.id,
    );
    if (index >= 0) {
      final currentItem = state.items[index];
      if (currentItem.quantity > 1) {
        final newItems = List<CartItem>.from(state.items);
        newItems[index] = newItems[index].copyWith(
          quantity: currentItem.quantity - 1,
        );
        emit(CartState(items: newItems));
      } else {
        // Remove if quantity becomes 0
        add(RemoveFromCart(event.product));
      }
    }
  }
}
