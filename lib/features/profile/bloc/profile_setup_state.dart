import 'package:equatable/equatable.dart';

enum ProfileSetupStatus { initial, loading, success, failure }

class ProfileSetupState extends Equatable {
  final String fullName;
  final String phone;
  final String gender;
  final DateTime? dob;
  final Map<String, String>
  address; // pincode, state, city, houseNo, area, addressType
  final ProfileSetupStatus status;
  final String? errorMessage;

  const ProfileSetupState({
    this.fullName = '',
    this.phone = '',
    this.gender = 'MALE',
    this.dob,
    this.address = const {
      'addressType': 'HOME', // Default
    },
    this.status = ProfileSetupStatus.initial,
    this.errorMessage,
  });

  ProfileSetupState copyWith({
    String? fullName,
    String? phone,
    String? gender,
    DateTime? dob,
    Map<String, String>? address,
    ProfileSetupStatus? status,
    String? errorMessage,
  }) {
    return ProfileSetupState(
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      dob: dob ?? this.dob,
      address: address ?? this.address,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    fullName,
    phone,
    gender,
    dob,
    address,
    status,
    errorMessage,
  ];
}
