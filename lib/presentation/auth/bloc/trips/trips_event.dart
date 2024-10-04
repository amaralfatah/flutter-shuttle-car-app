part of 'trips_bloc.dart';

@freezed
class TripsEvent with _$TripsEvent {
  const factory TripsEvent.started() = _Started;

  const factory TripsEvent.fetchTrips() = _FetchTrips;
}
