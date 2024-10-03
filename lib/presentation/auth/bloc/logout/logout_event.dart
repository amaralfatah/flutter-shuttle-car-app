part of 'logout_bloc.dart';

@freezed
class LogOutEvent with _$LogOutEvent {
  const factory LogOutEvent.started() = _Started;
  const factory LogOutEvent.logout(String token) =
      _LogOut; // Event untuk logout
}
