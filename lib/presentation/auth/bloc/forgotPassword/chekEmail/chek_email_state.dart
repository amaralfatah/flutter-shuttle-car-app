part of 'chek_email_bloc.dart';

@freezed
class ChekEmailState with _$ChekEmailState {
  const factory ChekEmailState.initial() = _Initial;
  const factory ChekEmailState.loading() = _Loading;
  const factory ChekEmailState.success(ChekEmailResponseModel response) =
      _Success;
  const factory ChekEmailState.error(String message) = _Error;
}
