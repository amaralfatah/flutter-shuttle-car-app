part of 'trips_by_uuid_bloc.dart';

@freezed
class TripsByUuIdEvent with _$TripsByUuIdEvent {
  const factory TripsByUuIdEvent.fetchTripsByUuid(String uuid) =
      _FetchTripsByUuid;
}
