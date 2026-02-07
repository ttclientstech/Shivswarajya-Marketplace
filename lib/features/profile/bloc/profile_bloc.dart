import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

// --- State ---
// --- State ---
class ProfileState extends Equatable {
  final String name;
  final String email;
  final String avatarUrl;
  final String? language; // Made nullable for safety

  const ProfileState({
    this.name = 'Alex Johnson',
    this.email = 'alex.j@example.com',
    this.avatarUrl = 'https://i.pravatar.cc/150?u=alex',
    this.language = 'English',
  });

  ProfileState copyWith({
    String? name,
    String? email,
    String? avatarUrl,
    String? language,
  }) {
    return ProfileState(
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      language: language ?? this.language,
    );
  }

  @override
  List<Object?> get props => [name, email, avatarUrl, language];
}

// --- Bloc ---
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(const ProfileState()) {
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
  }
}
