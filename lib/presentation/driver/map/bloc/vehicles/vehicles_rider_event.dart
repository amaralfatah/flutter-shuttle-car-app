part of 'vehicles_rider_bloc.dart';

@freezed
class VehiclesRiderEvent with _$VehiclesRiderEvent {
  const factory VehiclesRiderEvent.updateVehiclesRider({
    required UpdateVehiclesRiderRequestModel data,
    required String vehicleRiderUuId,
  }) = _UpdateVehiclesRider;
}
