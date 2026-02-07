import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/models/payment_method.dart';

// --- Events ---
abstract class PaymentEvent extends Equatable {
  const PaymentEvent();
  @override
  List<Object> get props => [];
}

class AddPaymentMethod extends PaymentEvent {
  final PaymentMethod method;
  const AddPaymentMethod(this.method);
  @override
  List<Object> get props => [method];
}

class DeletePaymentMethod extends PaymentEvent {
  final String id;
  const DeletePaymentMethod(this.id);
  @override
  List<Object> get props => [id];
}

// --- State ---
class PaymentState extends Equatable {
  final List<PaymentMethod> methods;
  const PaymentState({this.methods = const []});

  @override
  List<Object> get props => [methods];
}

// --- Bloc ---
class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  PaymentBloc() : super(const PaymentState()) {
    on<AddPaymentMethod>((event, emit) {
      final updatedList = List<PaymentMethod>.from(state.methods)
        ..add(event.method);
      emit(PaymentState(methods: updatedList));
    });

    on<DeletePaymentMethod>((event, emit) {
      final updatedList = List<PaymentMethod>.from(state.methods)
        ..removeWhere((m) => m.id == event.id);
      emit(PaymentState(methods: updatedList));
    });
  }
}
