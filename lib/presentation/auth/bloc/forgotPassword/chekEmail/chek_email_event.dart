part of 'chek_email_bloc.dart';

@freezed
class ChekEmailEvent with _$ChekEmailEvent {
  const factory ChekEmailEvent.chekEmail(ChekEmailRequestModel data) =
      _ChekEmail;
}
