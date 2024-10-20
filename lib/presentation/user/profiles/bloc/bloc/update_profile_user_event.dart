part of 'update_profile_user_bloc.dart';

@freezed
class UpdateProfileUserEvent with _$UpdateProfileUserEvent {
  const factory UpdateProfileUserEvent.started() = _Started;
  const factory UpdateProfileUserEvent.updateProfileUser({
    required UpdateProfileRequestModel model,
  }) = _UpdateProfileUser;
}