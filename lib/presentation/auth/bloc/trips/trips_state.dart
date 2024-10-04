part of 'trips_bloc.dart';

@freezed
class TripsState with _$TripsState {
  const factory TripsState.initial() = _Initial;
  const factory TripsState.loading() = _Loading;
  const factory TripsState.success(TripsResponseModel tripsResponseModel) =
      _Success;
  const factory TripsState.error(String message) = _Error;
}
