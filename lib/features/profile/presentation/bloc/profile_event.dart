part of 'profile_bloc.dart';

sealed class ProfileEvent {
  const ProfileEvent();
}

final class ProfileStarted extends ProfileEvent {
  const ProfileStarted();
}

final class ProfileRefreshed extends ProfileEvent {
  const ProfileRefreshed();
}

final class ProfilePhotoChanged extends ProfileEvent {
  const ProfilePhotoChanged({required this.photoPath});

  final String photoPath;
}
