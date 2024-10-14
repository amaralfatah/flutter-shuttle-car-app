part of 'vehicle_rider_by_uuid_bloc.dart';

@freezed
class VehicleRiderByUuidEvent with _$VehicleRiderByUuidEvent {
  const factory VehicleRiderByUuidEvent.fetchVehicleRiderByUuid() =
      _FetchVehicleRiderByUuid;
}
