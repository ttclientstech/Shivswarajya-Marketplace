import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/core/models/shipping_address.dart';

// --- Events ---
abstract class AddressEvent extends Equatable {
  const AddressEvent();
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
  final ShippingAddress address;
  const AddAddress(this.address);
  @override
  List<Object> get props => [address];
}

class DeleteAddress extends AddressEvent {
  final String id;
  const DeleteAddress(this.id);
  @override
  List<Object> get props => [id];
}

// --- State ---
class AddressState extends Equatable {
  final List<ShippingAddress> addresses;
  final String? selectedAddressId;

  const AddressState({required this.addresses, this.selectedAddressId});

  ShippingAddress? get selectedAddress {
    try {
      return addresses.firstWhere((a) => a.id == selectedAddressId);
    } catch (_) {
      return addresses.isNotEmpty ? addresses.first : null;
    }
  }

  @override
  List<Object?> get props => [addresses, selectedAddressId];
}

// --- Bloc ---
class AddressBloc extends Bloc<AddressEvent, AddressState> {
  AddressBloc()
    : super(
        const AddressState(
          addresses: [
            ShippingAddress(
              id: '1',
              label: 'Home',
              addressLine: '123, Shivaji Nagar, Main Road',
              city: 'Pune',
              zipCode: '411005',
              contactNumber: '9876543210',
              landmark: 'Near Ganesh Temple',
            ),
            ShippingAddress(
              id: '2',
              label: 'Work',
              addressLine: 'Tech Park, Hinjewadi Phase 1',
              city: 'Pune',
              zipCode: '411057',
              contactNumber: '9123456780',
              landmark: 'Opposite Marriott Hotel',
            ),
            ShippingAddress(
              id: '3',
              label: 'Parents Home',
              addressLine: 'Sector 45, Seawoods',
              city: 'Navi Mumbai',
              zipCode: '400706',
              contactNumber: '9087654321',
            ),
          ],
          selectedAddressId: '1', // Default selection
        ),
      ) {
    on<SelectAddress>((event, emit) {
      emit(
        AddressState(addresses: state.addresses, selectedAddressId: event.id),
      );
    });

    on<AddAddress>((event, emit) {
      final updatedAddresses = List<ShippingAddress>.from(state.addresses)
        ..add(event.address);
      emit(
        AddressState(
          addresses: updatedAddresses,
          selectedAddressId: state.selectedAddressId,
        ),
      );
    });

    on<DeleteAddress>((event, emit) {
      final updatedAddresses = state.addresses
          .where((a) => a.id != event.id)
          .toList();

      // If the selected address was deleted, select the first available or null
      String? newSelectedId = state.selectedAddressId;
      if (state.selectedAddressId == event.id) {
        newSelectedId = updatedAddresses.isNotEmpty
            ? updatedAddresses.first.id
            : null;
      }

      emit(
        AddressState(
          addresses: updatedAddresses,
          selectedAddressId: newSelectedId,
        ),
      );
    });
  }
}
