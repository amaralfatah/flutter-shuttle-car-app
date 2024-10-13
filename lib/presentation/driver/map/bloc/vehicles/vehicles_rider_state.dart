part of 'vehicles_rider_bloc.dart';

@freezed
class VehiclesRiderState with _$VehiclesRiderState {
  const factory VehiclesRiderState.initial() = _Initial;
  const factory VehiclesRiderState.loading() = _Loading;
  const factory VehiclesRiderState.success(
      VehiclesRiderResponseModel response) = _Success;
  const factory VehiclesRiderState.error(String message) = _Error;
}
