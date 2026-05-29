import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:golub/src/feature/communication/models/call_signaling_dto.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

abstract interface class ICallWSService {
  Stream<CallSignalingDTO> get callStream;
  bool get isConnected;
  
  void connect({required String token});
  void sendSignal(CallSignalingDTO signal);
  void disconnect();
  void dispose();
}

class CallWSServiceImpl implements ICallWSService {
  WebSocketChannel? _channel;
  final StreamController<CallSignalingDTO> _controller = StreamController<CallSignalingDTO>.broadcast();

  @override
  Stream<CallSignalingDTO> get callStream => _controller.stream;

  @override
  bool get isConnected => _channel != null;

  @override
  void connect({required String token}) {
    disconnect();
    
    final uri = Uri.parse('wss://go.eom.kz/ws/call?token=$token');
    log('Connecting to Call WS: $uri', name: 'CallWSService');
    
    try {
      _channel = IOWebSocketChannel.connect(
        uri,
        pingInterval: const Duration(seconds: 30),
      );
      
      _channel!.stream.listen(
        (data) {
          try {
            final json = jsonDecode(data as String) as Map<String, dynamic>;
            final signal = CallSignalingDTO.fromJson(json);
            _controller.add(signal);
            log('Received Call Signal: ${signal.type}', name: 'CallWSService');
          } catch (e) {
            log('WS parse error: $e', name: 'CallWSService', error: e);
          }
        },
        onError: (error) {
          log('Call WS error: $error', name: 'CallWSService', error: error);
          _reconnect(token: token);
        },
        onDone: () {
          log('Call WS closed', name: 'CallWSService');
          _reconnect(token: token);
        },
      );
    } catch (e) {
      log('Call WS connection error: $e', name: 'CallWSService', error: e);
      _reconnect(token: token);
    }
  }

  void _reconnect({required String token}) {
    if (_channel != null) {
      disconnect();
      Future.delayed(const Duration(seconds: 3), () {
        connect(token: token);
      });
    }
  }

  @override
  void sendSignal(CallSignalingDTO signal) {
    if (_channel == null) {
      log('Cannot send signal: WS is not connected', name: 'CallWSService');
      return;
    }
    _channel!.sink.add(jsonEncode(signal.toJson()));
    log('Sent Call Signal: ${signal.type}', name: 'CallWSService');
  }

  @override
  void disconnect() {
    if (_channel != null) {
      log('Disconnecting Call WS', name: 'CallWSService');
      _channel?.sink.close();
      _channel = null;
    }
  }

  @override
  void dispose() {
    disconnect();
    _controller.close();
  }
}
