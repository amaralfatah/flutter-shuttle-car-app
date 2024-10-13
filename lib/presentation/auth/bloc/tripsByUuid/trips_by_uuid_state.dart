part of 'trips_by_uuid_bloc.dart';

@freezed
class TripsByUuIdState with _$TripsByUuIdState {
  const factory TripsByUuIdState.initial() = _Initial;
  const factory TripsByUuIdState.loading() = _Loading;
  const factory TripsByUuIdState.success(TripsByUuidResponseModel trips) =
      _Success;
  const factory TripsByUuIdState.error(String message) = _Error;
}
