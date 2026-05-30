import 'dart:io';
import 'package:dio/dio.dart';
import 'package:golub/src/core/rest_client/rest_client.dart';
import 'package:golub/src/core/utils/talker_logger_util.dart';
import 'package:golub/src/feature/communication/models/chat_dto.dart';
import 'package:golub/src/feature/communication/models/message_dto.dart';
import 'package:golub/src/feature/auth/models/response/user_dto.dart';

abstract interface class ICommunicationRemoteDS {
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
}

class CommunicationRemoteDSImpl implements ICommunicationRemoteDS {
  const CommunicationRemoteDSImpl({
    required this.restClient,
  });

  final IRestClient restClient;

  @override
  Future<List<ChatDTO>> getConversations() async {
    try {
      final response = await restClient.get('/conversations');
      final dynamic listData = response['data'] ?? response;
      if (listData is List) {
        return listData
            .map((json) => ChatDTO.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#getConversations - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<ChatDTO> createConversation({required int partnerId}) async {
    try {
      final response = await restClient.post(
        '/conversations',
        body: {'participant_id': partnerId},
      );
      final dynamic data = response['data'] ?? response;
      final map = data as Map<String, dynamic>;
      
      return ChatDTO(
        conversationId: map['id'] as int?,
        partnerId: partnerId,
      );
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#createConversation - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<List<MessageDTO>> getMessages({required int conversationId}) async {
    try {
      final response = await restClient.get('/conversations/$conversationId/messages');
      final dynamic listData = response['data'] ?? response;
      if (listData is List) {
        return listData
            .map((json) => MessageDTO.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#getMessages - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<void> markAsRead({required int conversationId}) async {
    try {
      await restClient.post('/conversations/$conversationId/read', body: {});
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#markAsRead - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<void> deleteMessage({required int messageId}) async {
    try {
      await restClient.delete('/messages/$messageId');
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#deleteMessage - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<void> editMessage({required int messageId, required String text}) async {
    try {
      await restClient.put(
        '/messages/$messageId',
        body: {'text': text},
      );
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#editMessage - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<MessageDTO> sendVoiceMessage({required int conversationId, required File voiceFile}) async {
    try {
      final formData = FormData.fromMap({
        'voice': await MultipartFile.fromFile(voiceFile.path),
      });
      final response = await restClient.post(
        '/conversations/$conversationId/voice',
        body: formData,
      );
      final dynamic data = response['data'] ?? response;
      return MessageDTO.fromJson(data as Map<String, dynamic>);
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#sendVoiceMessage - $e', e, st);
      rethrow;
    }
  }

  @override
  Future<List<UserDTO>> searchUsers({required String query}) async {
    try {
      final response = await restClient.get(
        '/users/search',
        queryParams: {'q': query},
      );
      final dynamic listData = response['data'] ?? response;
      if (listData is List) {
        return listData
            .map((json) => UserDTO.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e, st) {
      TalkerLoggerUtil.talker.error('#searchUsers - $e', e, st);
      rethrow;
    }
  }
}
