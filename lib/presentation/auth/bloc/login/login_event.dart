part of 'login_bloc.dart';

@freezed
class LogInEvent with _$LogInEvent {
  const factory LogInEvent.started() = _Started;
  const factory LogInEvent.login(
    LogInRequestModel data,
  ) = _LogIn;
}
