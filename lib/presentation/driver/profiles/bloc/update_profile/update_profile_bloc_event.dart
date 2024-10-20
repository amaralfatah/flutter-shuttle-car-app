part of 'update_profile_bloc_bloc.dart';

@freezed
class UpdateProfileBlocEvent with _$UpdateProfileBlocEvent {
  const factory UpdateProfileBlocEvent.started() = _Started;
  const factory UpdateProfileBlocEvent.updateProfile({
    required UpdateProfileRequestModel model,
  }) = _UpdateProfile;
}
