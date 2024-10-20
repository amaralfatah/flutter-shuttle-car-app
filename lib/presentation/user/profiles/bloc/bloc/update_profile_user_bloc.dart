import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../data/datastores/profile_remote_datastore.dart';
import '../../../../../data/models/requests/update_profile_request_model.dart';

part 'update_profile_user_event.dart';
part 'update_profile_user_state.dart';
part 'update_profile_user_bloc.freezed.dart';

class UpdateProfileUserBloc extends Bloc<UpdateProfileUserEvent, UpdateProfileUserState> {
  final ProfileRemoteDataStore _dataStore;

  UpdateProfileUserBloc(this._dataStore) : super(const UpdateProfileUserState.initial()) {
    on<_UpdateProfileUser>(_onUpdateProfile);
  }

  Future<void> _onUpdateProfile(_UpdateProfileUser event, Emitter<UpdateProfileUserState> emit) async {
    emit(const UpdateProfileUserState.loading());
    try {
      final response = await _dataStore.sendRequest(event.model);
      final message = await ProfileRemoteDataStore.getResponse(response);
      emit(UpdateProfileUserState.success(message));
    } catch (e) {
      emit(UpdateProfileUserState.error(e.toString()));
    }
  }
}


// flutter pub run build_runner build --delete-conflicting-outputs 