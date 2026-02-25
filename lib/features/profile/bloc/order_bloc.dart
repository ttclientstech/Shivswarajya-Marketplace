import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/models/order.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';
import 'package:shivswarajya_marketplace/features/categories/data/product_repository.dart';
import 'package:shivswarajya_marketplace/features/profile/repository/order_repository.dart';

// --- Events ---
abstract class OrderEvent extends Equatable {
  const OrderEvent();
  @override
  List<Object> get props => [];
}

class FetchOrders extends OrderEvent {}

class FetchOrderDetails extends OrderEvent {
  final String orderId;
  const FetchOrderDetails(this.orderId);
  @override
  List<Object> get props => [orderId];
}

// --- State ---
enum OrderStatus { initial, loading, success, failure }

class OrderState extends Equatable {
  final OrderStatus status;
  final List<Order> orders;
  final Order? selectedOrder;
  final String? errorMessage;

  const OrderState({
    this.status = OrderStatus.initial,
    this.orders = const [],
    this.selectedOrder,
    this.errorMessage,
  });

  OrderState copyWith({
    OrderStatus? status,
    List<Order>? orders,
    Order? selectedOrder,
    String? errorMessage,
  }) {
    return OrderState(
      status: status ?? this.status,
      orders: orders ?? this.orders,
      selectedOrder: selectedOrder ?? this.selectedOrder,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, orders, selectedOrder, errorMessage];
}

// --- Bloc ---
class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderRepository _orderRepository;
  final AuthRepository _authRepository;
  final ProductRepository _productRepository;

  OrderBloc({
    OrderRepository? orderRepository,
    AuthRepository? authRepository,
    ProductRepository? productRepository,
  }) : _orderRepository = orderRepository ?? OrderRepository(),
       _authRepository = authRepository ?? AuthRepository(),
       _productRepository = productRepository ?? ProductRepository(),
       super(const OrderState()) {
    on<FetchOrders>(_onFetchOrders);
    on<FetchOrderDetails>(_onFetchOrderDetails);
  }

  Future<void> _onFetchOrders(
    FetchOrders event,
    Emitter<OrderState> emit,
  ) async {
    emit(state.copyWith(status: OrderStatus.loading));
    try {
      final token = _authRepository.token;
      if (token == null) {
        emit(
          state.copyWith(
            status: OrderStatus.failure,
            errorMessage: 'User not logged in',
          ),
        );
        return;
      }
      final orders = await _orderRepository.getOrders(token);
      emit(state.copyWith(status: OrderStatus.success, orders: orders));
    } catch (e) {
      emit(
        state.copyWith(status: OrderStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onFetchOrderDetails(
    FetchOrderDetails event,
    Emitter<OrderState> emit,
  ) async {
    emit(state.copyWith(status: OrderStatus.loading));
    try {
      final token = _authRepository.token;
      if (token == null) {
        emit(
          state.copyWith(
            status: OrderStatus.failure,
            errorMessage: 'User not logged in',
          ),
        );
        return;
      }
      var order = await _orderRepository.getOrderDetails(token, event.orderId);

      // Fetch images for items if missing
      final updatedItems = await Future.wait(
        order.items.map((item) async {
          if (item.image == null || item.image!.isEmpty) {
            try {
              final product = await _productRepository.getProductById(
                item.productId,
              );
              if (product != null && product.image.isNotEmpty) {
                return item.copyWith(image: product.image);
              }
            } catch (_) {}
          }
          return item;
        }),
      );

      order = Order(
        id: order.id,
        orderNumber: order.orderNumber,
        customerId: order.customerId,
        date: order.date,
        items: updatedItems,
        totalAmount: order.totalAmount,
        status: order.status,
        paymentMethod: order.paymentMethod,
        paymentStatus: order.paymentStatus,
        shippingAddress: order.shippingAddress,
      );

      emit(state.copyWith(status: OrderStatus.success, selectedOrder: order));
    } catch (e) {
      emit(
        state.copyWith(status: OrderStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
