part of 'update_profile_bloc_bloc.dart';

@freezed
class UpdateProfileBlocState with _$UpdateProfileBlocState {
  const factory UpdateProfileBlocState.initial() = _Initial;
  const factory UpdateProfileBlocState.loading() = _Loading;
  const factory UpdateProfileBlocState.success(String message) = _Success;
  const factory UpdateProfileBlocState.error(String message) = _Error;
}
