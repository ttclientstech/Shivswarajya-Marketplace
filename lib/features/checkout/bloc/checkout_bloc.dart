import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';
import 'package:shivswarajya_marketplace/features/checkout/bloc/checkout_event.dart';
import 'package:shivswarajya_marketplace/features/checkout/bloc/checkout_state.dart';
import 'package:shivswarajya_marketplace/features/checkout/data/checkout_repository.dart';
import 'package:shivswarajya_marketplace/features/profile/repository/address_repository.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  final CheckoutRepository _checkoutRepository;
  final AddressRepository _addressRepository;
  final AuthRepository _authRepository;

  CheckoutBloc({
    CheckoutRepository? checkoutRepository,
    AddressRepository? addressRepository,
    AuthRepository? authRepository,
  }) : _checkoutRepository = checkoutRepository ?? CheckoutRepository(),
       _addressRepository = addressRepository ?? AddressRepository(),
       _authRepository = authRepository ?? AuthRepository(),
       super(const CheckoutState()) {
    on<LoadCheckout>(_onLoadCheckout);
    on<SelectAddress>(_onSelectAddress);
    on<PlaceOrderEvent>(_onPlaceOrder);
  }

  Future<void> _onLoadCheckout(
    LoadCheckout event,
    Emitter<CheckoutState> emit,
  ) async {
    emit(state.copyWith(status: CheckoutStatus.loading));
    try {
      final token = _authRepository.token;
      if (token == null) {
        emit(
          state.copyWith(
            status: CheckoutStatus.failure,
            errorMessage: 'User not logged in',
          ),
        );
        return;
      }

      final addresses = await _addressRepository.getAddresses(token);
      final defaultAddress = addresses.isNotEmpty
          ? (addresses.any((a) => a.isDefault)
                ? addresses.firstWhere((a) => a.isDefault)
                : addresses.first)
          : null;

      emit(
        state.copyWith(
          status: CheckoutStatus.loaded,
          addresses: addresses,
          selectedAddress: defaultAddress,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CheckoutStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void _onSelectAddress(SelectAddress event, Emitter<CheckoutState> emit) {
    emit(state.copyWith(selectedAddress: event.address));
  }

  Future<void> _onPlaceOrder(
    PlaceOrderEvent event,
    Emitter<CheckoutState> emit,
  ) async {
    print(
      'CheckoutBloc: PlaceOrderEvent received. PaymentMethod: ${event.paymentMethod}',
    );
    if (state.selectedAddress == null) {
      print('CheckoutBloc: Selected address is null');
      emit(
        state.copyWith(
          status: CheckoutStatus.failure,
          errorMessage: 'Please select a delivery address',
        ),
      );
      return;
    }

    emit(state.copyWith(status: CheckoutStatus.processing));
    print('CheckoutBloc: Emitted Processing state');

    try {
      final token = _authRepository.token;
      if (token == null) {
        print('CheckoutBloc: Token is null');
        emit(
          state.copyWith(
            status: CheckoutStatus.failure,
            errorMessage: 'Session expired. Please login again.',
          ),
        );
        return;
      }

      print('CheckoutBloc: Calling placeOrder repository...');
      final order = await _checkoutRepository.placeOrder(
        token,
        state.selectedAddress!.id!,
        event.paymentMethod,
      );
      print(
        'CheckoutBloc: placeOrder successful. Order ID: ${order.orderNumber}',
      );

      emit(state.copyWith(status: CheckoutStatus.success, placedOrder: order));
      print('CheckoutBloc: Emitted Success state');
    } catch (e, stackTrace) {
      print('CheckoutBloc: Error placing order: $e');
      print(stackTrace);
      emit(
        state.copyWith(
          status: CheckoutStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
