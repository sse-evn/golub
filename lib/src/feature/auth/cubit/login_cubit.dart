import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:golub/src/feature/auth/data/auth_repository.dart';
import 'package:golub/src/feature/auth/models/request/user_payload.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';

part 'login_cubit.freezed.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({
    required IAuthRepository authRepository,
  })  : _authRepository = authRepository,
        super(const LoginState.initial());

  final IAuthRepository _authRepository;

  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(const LoginState.loading());
    try {
      final payload = UserPayload(
        username: username,
        password: password,
      );
      final result = await _authRepository.login(payload: payload);
      emit(LoginState.success(authDTO: result));
    } catch (e) {
      emit(LoginState.error(message: e.toString()));
    }
  }
}

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _Initial;
  const factory LoginState.loading() = _Loading;
  const factory LoginState.success({required AuthDTO authDTO}) = _Success;
  const factory LoginState.error({required String message}) = _Error;
}
