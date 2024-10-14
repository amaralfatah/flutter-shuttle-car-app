part of 'vehicle_rider_by_uuid_bloc.dart';

@freezed
class VehicleRiderByUuidState with _$VehicleRiderByUuidState {
  const factory VehicleRiderByUuidState.initial() = _Initial;
  const factory VehicleRiderByUuidState.loading() = _Loading;
  const factory VehicleRiderByUuidState.success(
      VehicleRiderByUuidResponseModel response) = _Success;
  const factory VehicleRiderByUuidState.error(String message) = _Error;
}
