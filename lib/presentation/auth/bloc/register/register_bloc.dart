import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shuttle_car/data/datastores/auth_remote_datastore.dart';
import '../../../../data/models/requests/register_request_model.dart';
import '../../../../data/models/responses/register_response_model.dart';

part 'register_event.dart';
part 'register_state.dart';
part 'register_bloc.freezed.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  RegisterBloc() : super(const _Initial()) {
    on<_Register>((event, emit) async {
      emit(const _Loading());
      final response = await AuthRemoteDatastore().register(event.data);
      response.fold(
        (l) => emit(_Error(l)), // Ensure this returns a user-friendly message
        (r) => emit(_Success(r)),
      );
    });
  }
}


// flutter pub run build_runner build --delete-conflicting-outputs 
