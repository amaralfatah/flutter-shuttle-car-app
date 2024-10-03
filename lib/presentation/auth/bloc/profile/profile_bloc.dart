// profile_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../data/models/responses/profile_reponse_model.dart';

import '../../../../../data/datastores/auth_remote_datastore.dart';

part 'profile_bloc.freezed.dart';
part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(const _Initial()) {
    on<_FetchProfile>((event, emit) async {
      emit(const _Loading());

      final response = await AuthRemoteDatastore().profileDataStore();
      response.fold(
        (error) => emit(_Error(error)),
        (profileResponseModel) => emit(_Success(profileResponseModel)),
      );
    });
  }
}
