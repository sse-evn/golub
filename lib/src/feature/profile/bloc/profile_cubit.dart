import 'package:image_picker/image_picker.dart';
import 'package:golub/src/core/rest_client/rest_client.dart';
import 'package:golub/src/feature/auth/models/request/user_payload.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';
import 'package:golub/src/feature/profile/data/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_cubit.freezed.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required IProfileRepository repository,
  })  : _repository = repository,
        super(const ProfileState.initial());
  final IProfileRepository _repository;

  Future<void> updateProfile({
    required UserPayload userPayload,
    XFile? avatar,
  }) async {
    try {
      emit(const ProfileState.loading());

      final result = await _repository.editAccount(
          userPayload: userPayload, avatar: avatar);
      // log('$user', name: 'edit cubit response');
      emit(ProfileState.loaded(dto: result));
    } on RestClientException catch (e) {
      emit(
        ProfileState.error(
          message: e.message,
        ),
      );
    } catch (e) {
      emit(
        ProfileState.error(
          message: e.toString(),
        ),
      );
    }
  }

  Future<void> deleteProfile() async {
    try {
      emit(const ProfileState.loading());

      await _repository.deleteAccount();
      // log('$user', name: 'edit cubit response');
      emit(const ProfileState.deleted());
    } on RestClientException catch (e) {
      emit(
        ProfileState.error(
          message: e.message,
        ),
      );
    } catch (e) {
      emit(
        ProfileState.error(
          message: e.toString(),
        ),
      );
    }
  }
}

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _InitialState;

  const factory ProfileState.loading() = _LoadingState;
  const factory ProfileState.deleted() = _DeletedState;

  const factory ProfileState.loaded({required UserDTO dto}) = _LoadedState;

  const factory ProfileState.error({
    required String message,
  }) = _ErrorState;
}
