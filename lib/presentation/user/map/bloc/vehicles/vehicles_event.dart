part of 'vehicles_bloc.dart';

@freezed
class VehiclesEvent with _$VehiclesEvent {
  const factory VehiclesEvent.started() = _Started;
  const factory VehiclesEvent.updateVehicles({
    required UpdateVehiclesRequestModel data,
    required String vehicleUuId,
  }) = _UpdateVehicles;
}
