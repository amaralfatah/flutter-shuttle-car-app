import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shuttle_car/data/datastores/auth_remote_datastore.dart';
import 'package:shuttle_car/data/models/responses/trips_response_by_uuid.dart';

part 'trips_by_uuid_event.dart';
part 'trips_by_uuid_state.dart';
part 'trips_by_uuid_bloc.freezed.dart';

class TripsByUuidBloc extends Bloc<TripsByUuIdEvent, TripsByUuIdState> {
  TripsByUuidBloc() : super(const _Initial()) {
    on<_FetchTripsByUuid>((event, emit) async {
      emit(const _Loading());

      // Fetch trips by UUID from the data store
      final response =
          await AuthRemoteDatastore().getTripsByUuIdDataStore(event.uuid);
      response.fold(
        (l) => emit(_Error(l)), // Emit error if failed
        (r) => emit(_Success(r)), // Emit success with response data
      );
    });
  }
}
