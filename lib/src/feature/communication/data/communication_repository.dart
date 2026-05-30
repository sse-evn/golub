import 'dart:io';
import 'package:golub/src/feature/communication/data/chat_ws_service.dart';
import 'package:golub/src/feature/communication/data/communication_remote_ds.dart';
import 'package:golub/src/feature/communication/models/chat_dto.dart';
import 'package:golub/src/feature/communication/models/message_dto.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';

abstract interface class ICommunicationRepository {
  /// Получить список всех диалогов пользователя.
  Future<List<ChatDTO>> getConversations();

  /// Создать или получить существующий диалог с пользователем.
  Future<ChatDTO> createConversation({required int partnerId});

  /// Получить список сообщений для конкретного диалога.
  Future<List<MessageDTO>> getMessages({required int conversationId});

  /// Отметить сообщения в диалоге как прочитанные.
  Future<void> markAsRead({required int conversationId});

  /// Удалить сообщение по его идентификатору.
  Future<void> deleteMessage({required int messageId});

  /// Отредактировать текст сообщения.
  Future<void> editMessage({required int messageId, required String text});

  /// Отправить голосовое сообщение в диалог.
  Future<MessageDTO> sendVoiceMessage({required int conversationId, required File voiceFile});

  /// Поиск пользователей по их имени пользователя (username) или отображаемому имени.
  Future<List<UserDTO>> searchUsers({required String query});

  /// Сервис WebSocket для чата.
  IChatWebSocketService get wsService;
}

class CommunicationRepositoryImpl implements ICommunicationRepository {
  const CommunicationRepositoryImpl({
    required ICommunicationRemoteDS remoteDS,
    required IChatWebSocketService wsService,
  }) : _remoteDS = remoteDS,
       _wsService = wsService;

  final ICommunicationRemoteDS _remoteDS;
  final IChatWebSocketService _wsService;

  @override
  IChatWebSocketService get wsService => _wsService;

  @override
  Future<List<ChatDTO>> getConversations() {
    return _remoteDS.getConversations();
  }

  @override
  Future<ChatDTO> createConversation({required int partnerId}) {
    return _remoteDS.createConversation(partnerId: partnerId);
  }

  @override
  Future<List<MessageDTO>> getMessages({required int conversationId}) {
    return _remoteDS.getMessages(conversationId: conversationId);
  }

  @override
  Future<void> markAsRead({required int conversationId}) {
    return _remoteDS.markAsRead(conversationId: conversationId);
  }

  @override
  Future<void> deleteMessage({required int messageId}) {
    return _remoteDS.deleteMessage(messageId: messageId);
  }

  @override
  Future<void> editMessage({required int messageId, required String text}) {
    return _remoteDS.editMessage(messageId: messageId, text: text);
  }

  @override
  Future<MessageDTO> sendVoiceMessage({required int conversationId, required File voiceFile}) {
    return _remoteDS.sendVoiceMessage(conversationId: conversationId, voiceFile: voiceFile);
  }

  @override
  Future<List<UserDTO>> searchUsers({required String query}) {
    return _remoteDS.searchUsers(query: query);
  }
}