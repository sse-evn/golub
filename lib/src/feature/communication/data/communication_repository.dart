import 'dart:io';
import 'package:golub/src/feature/communication/data/chat_ws_service.dart';
import 'package:golub/src/feature/communication/data/communication_remote_ds.dart';
import 'package:golub/src/feature/communication/models/chat_dto.dart';
import 'package:golub/src/feature/communication/models/message_dto.dart';

abstract interface class ICommunicationRepository {
  Future<List<ChatDTO>> getConversations();
  Future<List<MessageDTO>> getMessages({required int conversationId});
  Future<void> markAsRead({required int conversationId});
  Future<void> deleteMessage({required int messageId});
  Future<MessageDTO> sendVoiceMessage({required int conversationId, required File voiceFile});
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
  Future<MessageDTO> sendVoiceMessage({required int conversationId, required File voiceFile}) {
    return _remoteDS.sendVoiceMessage(conversationId: conversationId, voiceFile: voiceFile);
  }
}