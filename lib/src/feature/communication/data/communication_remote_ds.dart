import 'package:golub/src/core/rest_client/rest_client.dart';
import 'package:golub/src/core/utils/talker_logger_util.dart';
import 'package:golub/src/feature/communication/models/chat_dto.dart';
import 'package:golub/src/feature/communication/models/message_dto.dart';

abstract interface class ICommunicationRemoteDS {
  Future<List<ChatDTO>> getConversations();
  Future<List<MessageDTO>> getMessages({required int conversationId});
  Future<void> markAsRead({required int conversationId});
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
}
