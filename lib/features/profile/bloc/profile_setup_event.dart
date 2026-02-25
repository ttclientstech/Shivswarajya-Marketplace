import 'package:equatable/equatable.dart';

abstract class ProfileSetupEvent extends Equatable {
  const ProfileSetupEvent();

  @override
  List<Object> get props => [];
}

class ProfileFullNameChanged extends ProfileSetupEvent {
  final String fullName;
  const ProfileFullNameChanged(this.fullName);
  @override
  List<Object> get props => [fullName];
}

class ProfilePhoneChanged extends ProfileSetupEvent {
  final String phone;
  const ProfilePhoneChanged(this.phone);
  @override
  List<Object> get props => [phone];
}

class ProfileGenderChanged extends ProfileSetupEvent {
  final String gender;
  const ProfileGenderChanged(this.gender);
  @override
  List<Object> get props => [gender];
}

class ProfileDobChanged extends ProfileSetupEvent {
  final DateTime dob;
  const ProfileDobChanged(this.dob);
  @override
  List<Object> get props => [dob];
}

class ProfileAddressChanged extends ProfileSetupEvent {
  final String key;
  final String value;
  const ProfileAddressChanged(this.key, this.value);
  @override
  List<Object> get props => [key, value];
}

class ProfileSubmit extends ProfileSetupEvent {
  final String token;
  const ProfileSubmit(this.token);
  @override
  List<Object> get props => [token];
}
