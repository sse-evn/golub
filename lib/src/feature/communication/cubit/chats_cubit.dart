import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:golub/src/feature/communication/data/communication_repository.dart';
import 'package:golub/src/feature/communication/models/chat_dto.dart';

part 'chats_cubit.freezed.dart';

class ChatsCubit extends Cubit<ChatsState> {
  ChatsCubit({
    required ICommunicationRepository repository,
  })  : _repository = repository,
        super(const ChatsState.initial());

  final ICommunicationRepository _repository;

  Future<void> getConversations() async {
    emit(const ChatsState.loading());
    try {
      final chats = await _repository.getConversations();
      emit(ChatsState.success(chats: chats));
    } catch (e) {
      emit(ChatsState.error(message: e.toString()));
    }
  }
}

@freezed
class ChatsState with _$ChatsState {
  const factory ChatsState.initial() = _Initial;
  const factory ChatsState.loading() = _Loading;
  const factory ChatsState.success({required List<ChatDTO> chats}) = _Success;
  const factory ChatsState.error({required String message}) = _Error;
}
