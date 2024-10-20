part of 'update_profile_user_bloc.dart';

@freezed
class UpdateProfileUserState with _$UpdateProfileUserState {
  const factory UpdateProfileUserState.initial() = _Initial;
  const factory UpdateProfileUserState.loading() = _Loading;
  const factory UpdateProfileUserState.success(String message) = _Success;
  const factory UpdateProfileUserState.error(String message) = _Error;
}
