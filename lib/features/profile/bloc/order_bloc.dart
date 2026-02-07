import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/models/order.dart';

// --- Events ---
abstract class OrderEvent extends Equatable {
  const OrderEvent();
  @override
  List<Object> get props => [];
}

class PlaceOrder extends OrderEvent {
  final Order order;
  const PlaceOrder(this.order);
  @override
  List<Object> get props => [order];
}

// --- State ---
class OrderState extends Equatable {
  final List<Order> orders;
  const OrderState({this.orders = const []});

  @override
  List<Object> get props => [orders];
}

// --- Bloc ---
class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc() : super(const OrderState()) {
    on<PlaceOrder>((event, emit) {
      final updatedOrders = List<Order>.from(state.orders)
        ..insert(0, event.order);
      emit(OrderState(orders: updatedOrders));
    });
  }
}

// Hack for list.from since List.from isn't working as 'list' prefix? No, simple List.from works.
// Wait, I used 'list.from', that's a typo in my thought. Correcting in code.
