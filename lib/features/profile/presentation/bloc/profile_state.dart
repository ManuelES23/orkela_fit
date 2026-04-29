part of 'profile_bloc.dart';

enum ProfileStatus { initial, loading, loaded, empty, error }

final class ProfileState extends Equatable {
  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.userLevel,
    this.errorMessage,
  });

  final ProfileStatus status;
  final UserProfile? profile;
  final UserLevel? userLevel;
  final String? errorMessage;

  ProfileState copyWith({
    ProfileStatus? status,
    UserProfile? profile,
    UserLevel? userLevel,
    String? errorMessage,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      userLevel: userLevel ?? this.userLevel,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, profile, userLevel, errorMessage];
}
