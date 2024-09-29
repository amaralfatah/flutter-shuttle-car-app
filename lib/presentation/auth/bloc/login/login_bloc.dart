import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shuttle_car/data/datastores/auth_remote_datastore.dart';

import '../../../../data/models/requests/login_request_model.dart';
import '../../../../data/models/responses/login_response_model.dart';

part 'login_bloc.freezed.dart';
part 'login_event.dart';
part 'login_state.dart';

class LogInBloc extends Bloc<LogInEvent, LogInState> {
  LogInBloc() : super(const _Initial()) {
    on<_LogIn>((event, emit) async {
      // ignore: unnecessary_null_comparison
      if (event.data != null) {
        emit(const _Loading());
        final response = await AuthRemoteDatastore().loginDataStore(event.data);
        response.fold(
          (l) => emit(_Error(l)), // Ensure this returns a user-friendly message
          (r) => emit(_Success(r)),
        );
        print('Event Data: ${event.data}');
      } else {
        emit(const _Error("Data tidak boleh null"));
      }
    });
  }
}
