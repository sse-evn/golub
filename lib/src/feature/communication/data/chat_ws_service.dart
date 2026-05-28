import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:golub/src/feature/communication/models/message_dto.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

abstract interface class IChatWebSocketService {
  Stream<MessageDTO> get messageStream;
  bool get isConnected;
  
  void connect({
    required String token,
    required int conversationId,
  });
  
  void sendMessage({required String text, required int conversationId});
  void disconnect();
  void dispose();
}

class ChatWebSocketServiceImpl implements IChatWebSocketService {
  WebSocketChannel? _channel;
  final StreamController<MessageDTO> _messageController = StreamController<MessageDTO>.broadcast();

  @override
  Stream<MessageDTO> get messageStream => _messageController.stream;

  @override
  bool get isConnected => _channel != null;

  @override
  void connect({
    required String token,
    required int conversationId,
  }) {
    disconnect(); // Close previous connection if any
    
    final uri = Uri.parse(
      'wss://go.eom.kz/ws?token=$token&conversation_id=$conversationId',
    );
    
    log('Connecting to WS: $uri', name: 'ChatWebSocketService');
    
    try {
      _channel = IOWebSocketChannel.connect(
        uri,
        pingInterval: const Duration(seconds: 30),
      );
      
      _channel!.stream.listen(
        (data) {
          try {
            final json = jsonDecode(data as String) as Map<String, dynamic>;
            final message = MessageDTO.fromJson(json);
            _messageController.add(message);
            log('Received message: ${message.id}', name: 'ChatWebSocketService');
          } catch (e) {
            log('WS parse error: $e', name: 'ChatWebSocketService', error: e);
          }
        },
        onError: (error) {
          log('WS error: $error', name: 'ChatWebSocketService', error: error);
          _reconnect(token: token, conversationId: conversationId);
        },
        onDone: () {
          log('WS closed', name: 'ChatWebSocketService');
          _reconnect(token: token, conversationId: conversationId);
        },
      );
    } catch (e) {
      log('WS connection error: $e', name: 'ChatWebSocketService', error: e);
      _reconnect(token: token, conversationId: conversationId);
    }
  }

  void _reconnect({required String token, required int conversationId}) {
    // Simple reconnect logic with delay
    if (_channel != null) {
      disconnect();
      Future.delayed(const Duration(seconds: 3), () {
        connect(token: token, conversationId: conversationId);
      });
    }
  }

  @override
  void sendMessage({required String text, required int conversationId}) {
    if (_channel == null) {
      log('Cannot send message: WS is not connected', name: 'ChatWebSocketService');
      return;
    }
    
    final payload = jsonEncode({
      'type': 'message',
      'text': text,
      'conversation_id': conversationId,
    });
    _channel!.sink.add(payload);
    log('Sent message text', name: 'ChatWebSocketService');
  }

  @override
  void disconnect() {
    if (_channel != null) {
      log('Disconnecting WS', name: 'ChatWebSocketService');
      _channel?.sink.close();
      _channel = null;
    }
  }

  @override
  void dispose() {
    disconnect();
    _messageController.close();
  }
}
