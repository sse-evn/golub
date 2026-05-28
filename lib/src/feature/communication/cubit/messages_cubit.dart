import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:golub/src/feature/communication/data/communication_repository.dart';
import 'package:golub/src/feature/communication/models/message_dto.dart';

part 'messages_cubit.freezed.dart';

class MessagesCubit extends Cubit<MessagesState> {
  MessagesCubit({
    required ICommunicationRepository repository,
  })  : _repository = repository,
        super(const MessagesState.initial());

  final ICommunicationRepository _repository;
  StreamSubscription<MessageDTO>? _wsSub;
  List<MessageDTO> _messages = [];
  int? _currentUserId;

  Future<void> init({
    required int conversationId,
    required String token,
    required int currentUserId,
  }) async {
    _currentUserId = currentUserId;
    emit(const MessagesState.loading());
    try {
      _messages = await _repository.getMessages(conversationId: conversationId);
      emit(MessagesState.success(messages: _messages, currentUserId: _currentUserId!));

      _repository.wsService.connect(token: token, conversationId: conversationId);

      _wsSub = _repository.wsService.messageStream.listen((newMessage) {
        final exists = _messages.any((m) => m.id == newMessage.id);
        if (!exists) {
          _messages = [..._messages, newMessage];
          emit(MessagesState.success(messages: _messages, currentUserId: _currentUserId!));
          // Backend doesn't have markAsRead endpoint yet
          // _repository.markAsRead(conversationId: conversationId).catchError((_) {});
        }
      });
      
      // Backend doesn't have markAsRead endpoint yet
      // _repository.markAsRead(conversationId: conversationId).catchError((_) {});
    } catch (e) {
      emit(MessagesState.error(message: e.toString()));
    }
  }

  void sendMessage(String text, int conversationId) {
    if (text.trim().isEmpty) return;
    _repository.wsService.sendMessage(text: text.trim(), conversationId: conversationId);
  }

  void deleteMessage(int messageId) {
    // Local deletion for now, since backend might not support it yet
    _messages.removeWhere((m) => m.id == messageId);
    if (_currentUserId != null) {
      emit(MessagesState.success(messages: _messages, currentUserId: _currentUserId!));
    }
  }

  @override
  Future<void> close() {
    _wsSub?.cancel();
    _repository.wsService.disconnect();
    return super.close();
  }
}

@freezed
class MessagesState with _$MessagesState {
  const factory MessagesState.initial() = _Initial;
  const factory MessagesState.loading() = _Loading;
  const factory MessagesState.success({
    required List<MessageDTO> messages,
    required int currentUserId,
  }) = _Success;
  const factory MessagesState.error({required String message}) = _Error;
}
