import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/models/shipping_address.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';
import 'package:shivswarajya_marketplace/features/profile/repository/address_repository.dart';

// --- Events ---
abstract class AddressEvent extends Equatable {
  const AddressEvent();
  @override
  List<Object> get props => [];
}

class LoadAddresses extends AddressEvent {
  const LoadAddresses();
  @override
  List<Object> get props => [];
}

class SelectAddress extends AddressEvent {
  final String id;
  const SelectAddress(this.id);
  @override
  List<Object> get props => [id];
}

class AddAddress extends AddressEvent {
  final String token;
  final Map<String, dynamic> addressData;
  const AddAddress(this.token, this.addressData);
  @override
  List<Object> get props => [token, addressData];
}

class DeleteAddress extends AddressEvent {
  final String id;
  const DeleteAddress(this.id);
  @override
  List<Object> get props => [id];
}

// --- State ---
enum AddressStatus { initial, loading, success, failure }

class AddressState extends Equatable {
  final AddressStatus status;
  final List<ShippingAddress> addresses;
  final String? selectedAddressId;
  final String? errorMessage;

  const AddressState({
    this.status = AddressStatus.initial,
    this.addresses = const [],
    this.selectedAddressId,
    this.errorMessage,
  });

  ShippingAddress? get selectedAddress {
    try {
      return addresses.firstWhere((a) => a.id == selectedAddressId);
    } catch (_) {
      return addresses.isNotEmpty ? addresses.first : null;
    }
  }

  AddressState copyWith({
    AddressStatus? status,
    List<ShippingAddress>? addresses,
    String? selectedAddressId,
    String? errorMessage,
  }) {
    return AddressState(
      status: status ?? this.status,
      addresses: addresses ?? this.addresses,
      selectedAddressId: selectedAddressId ?? this.selectedAddressId,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    addresses,
    selectedAddressId,
    errorMessage,
  ];
}

// --- Bloc ---
class AddressBloc extends Bloc<AddressEvent, AddressState> {
  final AddressRepository _addressRepository;
  final AuthRepository _authRepository;

  AddressBloc({
    AddressRepository? addressRepository,
    required AuthRepository authRepository,
  }) : _addressRepository = addressRepository ?? AddressRepository(),
       _authRepository = authRepository,
       super(const AddressState()) {
    on<LoadAddresses>((event, emit) async {
      emit(state.copyWith(status: AddressStatus.loading));
      try {
        final token = _authRepository.token;
        if (token == null) {
          emit(
            state.copyWith(
              status: AddressStatus.failure,
              errorMessage: 'User not authenticated',
            ),
          );
          return;
        }
        final addresses = await _addressRepository.getAddresses(token);
        // Auto-select the default address, or the first one if no default exists
        String? selectedId;
        if (addresses.isNotEmpty) {
          final defaultAddress = addresses.firstWhere(
            (a) => a.isDefault,
            orElse: () => addresses.first,
          );
          selectedId = defaultAddress.id;
        }

        emit(
          state.copyWith(
            status: AddressStatus.success,
            addresses: addresses,
            selectedAddressId: selectedId,
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            status: AddressStatus.failure,
            errorMessage: e.toString(),
          ),
        );
      }
    });

    on<SelectAddress>((event, emit) {
      emit(state.copyWith(selectedAddressId: event.id));
    });

    on<AddAddress>((event, emit) async {
      emit(state.copyWith(status: AddressStatus.loading));
      try {
        final newAddress = await _addressRepository.addAddress(
          event.token,
          event.addressData,
        );
        final updatedAddresses = List<ShippingAddress>.from(state.addresses)
          ..add(newAddress);

        emit(
          state.copyWith(
            status: AddressStatus.success,
            addresses: updatedAddresses,
            // Optionally select the new address
            selectedAddressId: newAddress.id,
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            status: AddressStatus.failure,
            errorMessage: e.toString(),
          ),
        );
      }
    });

    on<DeleteAddress>((event, emit) {
      // TODO: Implement API delete if available
      final updatedAddresses = state.addresses
          .where((a) => a.id != event.id)
          .toList();

      String? newSelectedId = state.selectedAddressId;
      if (state.selectedAddressId == event.id) {
        newSelectedId = updatedAddresses.isNotEmpty
            ? updatedAddresses.first.id
            : null;
      }

      emit(
        state.copyWith(
          addresses: updatedAddresses,
          selectedAddressId: newSelectedId,
        ),
      );
    });
  }
}
