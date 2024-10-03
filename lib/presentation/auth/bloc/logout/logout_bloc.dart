// logout_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../data/models/responses/logout_response_model.dart'; // Import LogoutResponseModel
import '../../../../../data/datastores/auth_remote_datastore.dart';

part 'logout_bloc.freezed.dart';
part 'logout_event.dart';
part 'logout_state.dart';

class LogoutBloc extends Bloc<LogOutEvent, LogOutState> {
  LogoutBloc() : super(const _Initial()) {
    on<_LogOut>((event, emit) async {
      // ignore: unnecessary_null_comparison
      if (event.token != null) {
        emit(const _Loading());
        final response =
            await AuthRemoteDatastore().logOutDataStore(event.token);
        response.fold(
          (l) => emit(_Error(l)), // Ensure this returns a user-friendly message
          (r) => emit(_Success(r)),
        );
        print('Event Data: ${event.token}');
      } else {
        emit(const _Error("Data tidak boleh null"));
      }
    });
  }
}
