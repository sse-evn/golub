import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:golub/src/feature/communication/models/webrtc_signaling_dto.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

abstract interface class IWebRTCWSService {
  Stream<WebRTCSignalingDTO> get webrtcStream;
  bool get isConnected;
  
  void connect({required String token});
  void sendSignal(WebRTCSignalingDTO signal);
  void disconnect();
  void dispose();
}

class WebRTCWSServiceImpl implements IWebRTCWSService {
  WebSocketChannel? _channel;
  final StreamController<WebRTCSignalingDTO> _controller = StreamController<WebRTCSignalingDTO>.broadcast();
  bool _isIntentionalDisconnect = false;
  Timer? _reconnectTimer;
  int _reconnectAttempts = 0;

  @override
  Stream<WebRTCSignalingDTO> get webrtcStream => _controller.stream;

  @override
  bool get isConnected => _channel != null;

  @override
  void connect({required String token}) {
    _isIntentionalDisconnect = false;
    _reconnectTimer?.cancel();
    
    if (_channel != null) {
      _channel?.sink.close();
      _channel = null;
    }
    
    final uri = Uri.parse('wss://go.eom.kz/ws/webrtc?token=$token');
    log('Connecting to WebRTC WS: $uri', name: 'WebRTCWSService');
    
    try {
      _channel = IOWebSocketChannel.connect(
        uri,
        pingInterval: const Duration(seconds: 30),
      );
      
      _reconnectAttempts = 0;
      
      _channel!.stream.listen(
        (data) {
          try {
            final json = jsonDecode(data as String) as Map<String, dynamic>;
            final signal = WebRTCSignalingDTO.fromJson(json);
            _controller.add(signal);
            log('Received WebRTC Signal: ${signal.type}', name: 'WebRTCWSService');
          } catch (e) {
            log('WS parse error: $e', name: 'WebRTCWSService', error: e);
          }
        },
        onError: (error) {
          log('WebRTC WS error: $error', name: 'WebRTCWSService', error: error);
          _scheduleReconnect(token: token);
        },
        onDone: () {
          log('WebRTC WS closed', name: 'WebRTCWSService');
          _scheduleReconnect(token: token);
        },
      );
    } catch (e) {
      log('WebRTC WS connection error: $e', name: 'WebRTCWSService', error: e);
      _scheduleReconnect(token: token);
    }
  }

  void _scheduleReconnect({required String token}) {
    if (_isIntentionalDisconnect) return;
    
    _reconnectTimer?.cancel();
    _channel?.sink.close();
    _channel = null;
    
    _reconnectAttempts++;
    final delaySeconds = _reconnectAttempts > 5 ? 10 : 3;
    
    log('Scheduling WebRTC WS reconnect in $delaySeconds seconds... (Attempt $_reconnectAttempts)', name: 'WebRTCWSService');
    
    _reconnectTimer = Timer(Duration(seconds: delaySeconds), () {
      if (!_isIntentionalDisconnect) {
        connect(token: token);
      }
    });
  }

  @override
  void sendSignal(WebRTCSignalingDTO signal) {
    if (_channel == null) {
      log('Cannot send signal: WS is not connected', name: 'WebRTCWSService');
      return;
    }
    _channel!.sink.add(jsonEncode(signal.toJson()));
    log('Sent WebRTC Signal: ${signal.type}', name: 'WebRTCWSService');
  }

  @override
  void disconnect() {
    _isIntentionalDisconnect = true;
    _reconnectTimer?.cancel();
    if (_channel != null) {
      log('Disconnecting WebRTC WS', name: 'WebRTCWSService');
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
