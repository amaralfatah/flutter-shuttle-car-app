import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shuttle_car/data/datastores/auth_remote_datastore.dart';

import '../../../../data/models/responses/trips_response.model.dart';

part 'trips_event.dart';
part 'trips_state.dart';
part 'trips_bloc.freezed.dart';

class TripsBloc extends Bloc<TripsEvent, TripsState> {
  TripsBloc() : super(const _Initial()) {
    on<_FetchTrips>((event, emit) async {
      emit(const _Loading());

      final response = await AuthRemoteDatastore().getTripsDataStore();
      response.fold(
        (l) => emit(_Error(l)),
        (r) => emit(_Success(r)),
      );
    });
  }
}
