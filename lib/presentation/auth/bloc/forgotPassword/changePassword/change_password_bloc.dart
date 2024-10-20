import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shuttle_car/data/datastores/auth_remote_datastore.dart';

import '../../../../../data/models/requests/change_password_request_model.dart';
import '../../../../../data/models/responses/change_password_response_model.dart';

part 'change_password_bloc.freezed.dart';
part 'change_password_event.dart';
part 'change_password_state.dart';

class ChangePasswordBloc
    extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  ChangePasswordBloc() : super(const _Initial()) {
    on<_ChangePassword>(
      (event, emit) async {
        // ignore: unnecessary_null_comparison
        if (event.data != null) {
          emit(const _Loading());
          final response =
              await AuthRemoteDatastore().changePasswordDataStore(event.data);
          response.fold(
            (l) =>
                emit(_Error(l)), // Ensure this returns a user-friendly message
            (r) => emit(_Success(r)),
          );
          print('Event Data: ${event.data}');
        } else {
          emit(const _Error("Data tidak boleh null"));
        }
      },
    );
  }
}
