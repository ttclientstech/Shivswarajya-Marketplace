import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/profile_setup_event.dart';
import 'package:shivswarajya_marketplace/features/profile/bloc/profile_setup_state.dart';

class ProfileSetupBloc extends Bloc<ProfileSetupEvent, ProfileSetupState> {
  final AuthRepository _authRepository;

  ProfileSetupBloc({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository(),
      super(const ProfileSetupState()) {
    on<ProfileFullNameChanged>(_onFullNameChanged);
    on<ProfilePhoneChanged>(_onPhoneChanged);
    on<ProfileGenderChanged>(_onGenderChanged);
    on<ProfileDobChanged>(_onDobChanged);
    on<ProfileAddressChanged>(_onAddressChanged);
    on<ProfileSubmit>(_onSubmit);
  }

  void _onFullNameChanged(
    ProfileFullNameChanged event,
    Emitter<ProfileSetupState> emit,
  ) {
    emit(state.copyWith(fullName: event.fullName));
  }

  void _onPhoneChanged(
    ProfilePhoneChanged event,
    Emitter<ProfileSetupState> emit,
  ) {
    emit(state.copyWith(phone: event.phone));
  }

  void _onGenderChanged(
    ProfileGenderChanged event,
    Emitter<ProfileSetupState> emit,
  ) {
    emit(state.copyWith(gender: event.gender));
  }

  void _onDobChanged(ProfileDobChanged event, Emitter<ProfileSetupState> emit) {
    emit(state.copyWith(dob: event.dob));
  }

  void _onAddressChanged(
    ProfileAddressChanged event,
    Emitter<ProfileSetupState> emit,
  ) {
    final updatedAddress = Map<String, String>.from(state.address);
    updatedAddress[event.key] = event.value;
    emit(state.copyWith(address: updatedAddress));
  }

  Future<void> _onSubmit(
    ProfileSubmit event,
    Emitter<ProfileSetupState> emit,
  ) async {
    emit(state.copyWith(status: ProfileSetupStatus.loading));

    try {
      final dobIso = state.dob != null
          ? state.dob!.toIso8601String().split('T')[0]
          : null; // Assuming YYYY-MM-DD format based on user request "1995-08-15"

      final profileData = {
        "fullName": state.fullName,
        "phone": state.phone,
        "gender": state.gender,
        "dateOfBirth": dobIso,
        "address": state.address,
      };

      await _authRepository.createProfile(profileData, event.token);
      emit(state.copyWith(status: ProfileSetupStatus.success));
    } catch (e) {
      emit(
        state.copyWith(
          status: ProfileSetupStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
