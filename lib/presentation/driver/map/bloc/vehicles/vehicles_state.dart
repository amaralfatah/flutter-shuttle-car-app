part of 'vehicles_bloc.dart';

@freezed
class VehiclesState with _$VehiclesState {
  const factory VehiclesState.initial() = _Initial;
  const factory VehiclesState.loading() = _Loading;
  const factory VehiclesState.success(
      VehiclesResponseModel vehiclesResponseModel) = _Success;
  const factory VehiclesState.error(String message) = _Error;
}
