part of 'logout_bloc.dart';

@freezed
class LogOutState with _$LogOutState {
  const factory LogOutState.initial() = _Initial;
  const factory LogOutState.loading() = _Loading;
  const factory LogOutState.success(LogoutResponseModel logOutResponseModel) =
      _Success;
  const factory LogOutState.error(String message) = _Error;
}
