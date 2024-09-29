part of 'login_bloc.dart';

@freezed
class LogInState with _$LogInState {
  const factory LogInState.initial() = _Initial;
  const factory LogInState.loading() = _Loading;
  const factory LogInState.success(LogInResponseModel logInResponseModel) =
      _Success;
  const factory LogInState.error(String message) = _Error;
}
