import 'dart:async';
import 'dart:io';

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
        final index = _messages.indexWhere((m) => m.id == newMessage.id);
        if (index != -1) {
          final newMessages = List<MessageDTO>.from(_messages);
          newMessages[index] = newMessage;
          _messages = newMessages;
          emit(MessagesState.success(messages: _messages, currentUserId: _currentUserId!));
        } else {
          _messages = [..._messages, newMessage];
          emit(MessagesState.success(messages: _messages, currentUserId: _currentUserId!));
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

  Future<void> sendVoiceMessage(String filePath, int conversationId) async {
    try {
      final file = File(filePath);
      final newMessage = await _repository.sendVoiceMessage(
        conversationId: conversationId, 
        voiceFile: file,
      );
      
      final exists = _messages.any((m) => m.id == newMessage.id);
      if (!exists) {
        _messages = [..._messages, newMessage];
        if (_currentUserId != null) {
          emit(MessagesState.success(messages: _messages, currentUserId: _currentUserId!));
        }
      }
    } catch (e) {
      // Failed to send voice message
    }
  }

  Future<void> deleteMessage(int messageId) async {
    // Save the message in case the API call fails
    final messageIndex = _messages.indexWhere((m) => m.id == messageId);
    if (messageIndex == -1) return;
    
    final messageToDelete = _messages[messageIndex];
    
    // Optimistic deletion
    _messages.removeAt(messageIndex);
    if (_currentUserId != null) {
      emit(MessagesState.success(messages: _messages, currentUserId: _currentUserId!));
    }

    try {
      await _repository.deleteMessage(messageId: messageId);
    } catch (e) {
      // Revert if failed
      _messages.insert(messageIndex, messageToDelete);
      if (_currentUserId != null) {
        emit(MessagesState.success(messages: _messages, currentUserId: _currentUserId!));
      }
    }
  }

  Future<void> editMessage(int messageId, String newText) async {
    final messageIndex = _messages.indexWhere((m) => m.id == messageId);
    if (messageIndex == -1) return;

    final oldMessage = _messages[messageIndex];
    final newMessage = oldMessage.copyWith(text: newText);

    // Optimistic update
    _messages[messageIndex] = newMessage;
    if (_currentUserId != null) {
      emit(MessagesState.success(messages: List.from(_messages), currentUserId: _currentUserId!));
    }

    try {
      await _repository.editMessage(messageId: messageId, text: newText);
    } catch (e) {
      // Revert if failed
      _messages[messageIndex] = oldMessage;
      if (_currentUserId != null) {
        emit(MessagesState.success(messages: List.from(_messages), currentUserId: _currentUserId!));
      }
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
