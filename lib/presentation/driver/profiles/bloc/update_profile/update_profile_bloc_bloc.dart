import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../data/datastores/profile_remote_datastore.dart';
import '../../../../../data/models/requests/update_profile_request_model.dart';

part 'update_profile_bloc_event.dart';
part 'update_profile_bloc_state.dart';
part 'update_profile_bloc_bloc.freezed.dart';

class UpdateProfileBloc extends Bloc<UpdateProfileBlocEvent, UpdateProfileBlocState> {
  final ProfileRemoteDataStore _dataStore;

  UpdateProfileBloc(this._dataStore) : super(const UpdateProfileBlocState.initial()) {
    on<_UpdateProfile>(_onUpdateProfile);
  }

  Future<void> _onUpdateProfile(_UpdateProfile event, Emitter<UpdateProfileBlocState> emit) async {
    emit(const UpdateProfileBlocState.loading());
    try {
      final response = await _dataStore.sendRequest(event.model);
      final message = await ProfileRemoteDataStore.getResponse(response);
      emit(UpdateProfileBlocState.success(message));
    } catch (e) {
      emit(UpdateProfileBlocState.error(e.toString()));
    }
  }
}


// flutter pub run build_runner build --delete-conflicting-outputs 