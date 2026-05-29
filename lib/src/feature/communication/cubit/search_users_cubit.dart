import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:golub/src/feature/communication/data/communication_repository.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';

part 'search_users_cubit.freezed.dart';

class SearchUsersCubit extends Cubit<SearchUsersState> {
  SearchUsersCubit({
    required ICommunicationRepository repository,
  })  : _repository = repository,
        super(const SearchUsersState.initial());

  final ICommunicationRepository _repository;

  Future<void> searchUsers(String query) async {
    if (query.isEmpty) {
      emit(const SearchUsersState.initial());
      return;
    }

    emit(const SearchUsersState.loading());
    try {
      final users = await _repository.searchUsers(query: query);
      emit(SearchUsersState.success(users: users));
    } catch (e) {
      emit(SearchUsersState.error(message: e.toString()));
    }
  }

  void clearSearch() {
    emit(const SearchUsersState.initial());
  }
}

@freezed
class SearchUsersState with _$SearchUsersState {
  const factory SearchUsersState.initial() = _Initial;
  const factory SearchUsersState.loading() = _Loading;
  const factory SearchUsersState.success({required List<UserDTO> users}) = _Success;
  const factory SearchUsersState.error({required String message}) = _Error;
}
