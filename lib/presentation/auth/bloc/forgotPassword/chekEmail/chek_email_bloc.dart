import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shuttle_car/data/datastores/auth_remote_datastore.dart';
import 'package:shuttle_car/data/models/requests/chek_email_reqeust_model.dart';

import '../../../../../data/models/responses/chek_response_email_model.dart';

part 'chek_email_bloc.freezed.dart';
part 'chek_email_event.dart';
part 'chek_email_state.dart';

class ChekEmailBloc extends Bloc<ChekEmailEvent, ChekEmailState> {
  ChekEmailBloc() : super(const _Initial()) {
    on<_ChekEmail>(
      (event, emit) async {
        // ignore: unnecessary_null_comparison
        if (event.data != null) {
          emit(const _Loading());
          final response =
              await AuthRemoteDatastore().chekEmailDataStore(event.data);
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
