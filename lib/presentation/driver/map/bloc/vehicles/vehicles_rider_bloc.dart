import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shuttle_car/data/datastores/auth_remote_datastore.dart';

import '../../../../../data/models/requests/update_vehicles_rider_request_model.dart';
import '../../../../../data/models/responses/vehicles_rider_response_model.dart';

part 'vehicles_rider_bloc.freezed.dart';
part 'vehicles_rider_event.dart';
part 'vehicles_rider_state.dart';

class VehiclesRiderBloc extends Bloc<VehiclesRiderEvent, VehiclesRiderState> {
  VehiclesRiderBloc() : super(const _Initial()) {
    on<_UpdateVehiclesRider>((event, emit) async {
      if (event.data != null) {
        emit(const _Loading());

        final response =
            await AuthRemoteDatastore().updateVehicleRiderDataStore(
          event.data,
          event.vehicleRiderUuId,
        );

        response.fold(
          (l) => emit(_Error(l)),
          (r) => emit(_Success(r)),
        );

        print('Event Data: ${event.data}');
      } else {
        emit(const _Error("Data tidak boleh null"));
      }
    });
  }
}
