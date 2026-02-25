import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';
import 'package:shivswarajya_marketplace/features/cart/data/cart_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:shivswarajya_marketplace/core/models/product.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository _cartRepository;
  final AuthRepository _authRepository;

  CartBloc({CartRepository? cartRepository, AuthRepository? authRepository})
    : _cartRepository = cartRepository ?? CartRepository(),
      _authRepository = authRepository ?? AuthRepository(),
      super(const CartState()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<IncrementQuantity>(_onIncrementQuantity);
    on<DecrementQuantity>(_onDecrementQuantity);
    on<ClearCart>((event, emit) => emit(const CartState()));
  }

  Future<void> _onLoadCart(LoadCart event, Emitter<CartState> emit) async {
    final token = _authRepository.token;
    if (token == null) {
      // If no token, maybe empty cart or error?
      // emit(state.copyWith(status: CartStatus.failure, errorMessage: 'User not logged in'));
      // Just empty for now?
      return;
    }

    emit(state.copyWith(status: CartStatus.loading));
    try {
      final items = await _cartRepository.getCart(token);
      emit(state.copyWith(status: CartStatus.success, items: items));
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onAddToCart(AddToCart event, Emitter<CartState> emit) async {
    final token = _authRepository.token;
    if (token == null) {
      emit(
        state.copyWith(
          status: CartStatus.failure,
          errorMessage: 'User not logged in',
        ),
      );
      return;
    }

    emit(state.copyWith(status: CartStatus.loading));

    try {
      await _cartRepository.addToCart(token, event.product.id, event.quantity);
      add(LoadCart()); // Refresh cart
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onIncrementQuantity(
    IncrementQuantity event,
    Emitter<CartState> emit,
  ) async {
    final token = _authRepository.token;
    if (token == null) return;

    // Find the cart item for the product
    final cartItem = state.items.firstWhere(
      (item) => item.product.id == event.product.id,
      orElse: () =>
          CartItem(id: '', product: event.product, quantity: 0), // Dummy
    );

    // If item not found (quantity 0), maybe we should add it?
    // But usually increment is called on existing items.
    // If quantity is 0, we can add to cart instead?
    if (cartItem.quantity == 0) {
      add(AddToCart(event.product, quantity: 1));
      return;
    }

    emit(state.copyWith(status: CartStatus.loading));
    try {
      await _cartRepository.updateCartItemQuantity(
        token,
        event.product.id,
        cartItem.quantity + 1,
      );
      add(LoadCart());
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onDecrementQuantity(
    DecrementQuantity event,
    Emitter<CartState> emit,
  ) async {
    final token = _authRepository.token;
    if (token == null) return;

    final cartItem = state.items.firstWhere(
      (item) => item.product.id == event.product.id,
      orElse: () => CartItem(id: '', product: event.product, quantity: 0),
    );

    // If item not found or quantity is 0, nothing to decrement
    if (cartItem.quantity == 0) return;

    if (cartItem.quantity <= 1) {
      // Logic for removal or minimum limit
      // For now, let's keep it at 1 or handle removal if backend supports it via quantity 0
      // Usually users want remove button for removal.
      return;
    }

    emit(state.copyWith(status: CartStatus.loading));
    try {
      await _cartRepository.updateCartItemQuantity(
        token,
        event.product.id,
        cartItem.quantity - 1,
      );
      add(LoadCart());
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) async {
    final token = _authRepository.token;
    if (token == null) return;

    emit(state.copyWith(status: CartStatus.loading));
    try {
      await _cartRepository.removeFromCart(token, event.product.id);
      add(LoadCart());
    } catch (e) {
      emit(
        state.copyWith(status: CartStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
