import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shuttle_car/data/datastores/auth_remote_datastore.dart';
import 'package:shuttle_car/data/models/responses/vehicle_rider_by_uuid_response_model.dart';
import 'package:shuttle_car/data/models/responses/vehicles_rider_response_model.dart';
import 'package:shuttle_car/presentation/driver/map/bloc/vehicles/vehicles_rider_bloc.dart';

part 'vehicle_rider_by_uuid_event.dart';
part 'vehicle_rider_by_uuid_state.dart';
part 'vehicle_rider_by_uuid_bloc.freezed.dart';

class VehicleRiderByUuidBloc
    extends Bloc<VehicleRiderByUuidEvent, VehicleRiderByUuidState> {
  VehicleRiderByUuidBloc() : super(const _Initial()) {
    on<_FetchVehicleRiderByUuid>((event, emit) async {
      emit(const _Loading());
      final response =
          await AuthRemoteDatastore().getVehicleRiderByUuIdDataStore();
      response.fold(
        (l) => emit(_Error(l)), // Emit error if failed
        (r) => emit(_Success(r)), // Emit success with response data
      );
    });
  }
}
