import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shivswarajya_marketplace/features/auth/repository/auth_repository.dart';

// --- Events ---
abstract class ProfileEvent extends Equatable {
  const ProfileEvent();
  @override
  List<Object> get props => [];
}

class UpdateName extends ProfileEvent {
  final String newName;
  const UpdateName(this.newName);
  @override
  List<Object> get props => [newName];
}

class UpdatePassword extends ProfileEvent {
  final String currentPassword;
  final String newPassword;
  const UpdatePassword({
    required this.currentPassword,
    required this.newPassword,
  });
  @override
  List<Object> get props => [currentPassword, newPassword];
}

class UpdateLanguage extends ProfileEvent {
  final String language;
  const UpdateLanguage(this.language);
  @override
  List<Object> get props => [language];
}

class ToggleNotifications extends ProfileEvent {
  final bool enabled;
  const ToggleNotifications(this.enabled);
  @override
  List<Object> get props => [enabled];
}

class LoadProfile extends ProfileEvent {}

// --- State ---
// --- State ---
class ProfileState extends Equatable {
  final String name;
  final String email;
  final String phone;
  final String avatarUrl;
  final String? language; // Made nullable for safety
  final bool? notificationsEnabled;

  const ProfileState({
    this.name = 'Alex Johnson',
    this.email = 'alex.j@example.com',
    this.phone = '9876543210',
    this.avatarUrl = 'https://i.pravatar.cc/150?u=alex',
    this.language = 'English',
    this.notificationsEnabled = true,
  });

  ProfileState copyWith({
    String? name,
    String? email,
    String? phone,
    String? avatarUrl,
    String? language,
    bool? notificationsEnabled,
  }) {
    return ProfileState(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      language: language ?? this.language,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  @override
  List<Object?> get props => [
    name,
    email,
    phone,
    avatarUrl,
    language,
    notificationsEnabled,
  ];
}

// --- Bloc ---
// --- Bloc ---
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final AuthRepository _authRepository; // Add repository dependency

  // Inject repository or use default
  ProfileBloc({AuthRepository? authRepository})
    : _authRepository = authRepository ?? AuthRepository(),
      super(const ProfileState()) {
    // Handler for LoadProfile
    on<LoadProfile>((event, emit) async {
      try {
        // Ensure we have a token (try existing repo token or reload)
        String? token = _authRepository.token;
        if (token == null) {
          await _authRepository.loadToken();
          token = _authRepository.token;
        }

        if (token != null) {
          final profileData = await _authRepository.getProfile(token);
          if (profileData != null) {
            emit(
              state.copyWith(
                name: profileData['fullName'] ?? profileData['name'] ?? 'User',
                email: _authRepository.email ?? 'user@example.com',
                phone: profileData['phone'] ?? '',
                avatarUrl:
                    profileData['profileImage'] ?? 'https://i.pravatar.cc/150',
                // Keep language as is or load from profile if available
              ),
            );
          }
        }
      } catch (e) {
        // Silently fail or log error, keep defaults or previous state
        print('Failed to load profile: $e');
      }
    });

    on<UpdateName>((event, emit) {
      emit(state.copyWith(name: event.newName));
    });

    on<UpdatePassword>((event, emit) {
      // In a real app, verify current password and call API
      // For now, we just simulate success or logging
      print('Password updated to: ${event.newPassword}');
    });

    on<UpdateLanguage>((event, emit) {
      emit(state.copyWith(language: event.language));
    });

    on<ToggleNotifications>((event, emit) {
      emit(state.copyWith(notificationsEnabled: event.enabled));
    });
  }
}
