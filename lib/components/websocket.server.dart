import 'dart:async';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:shared/shared.dart';

class WebSocketClient {
  WebSocketChannel? _channel;
  final StreamController<WSMessage> _messageController =
  StreamController<WSMessage>.broadcast();
  final StreamController<bool> _connectionController =
  StreamController<bool>.broadcast();
  final StreamController<String> _errorController =
  StreamController<String>.broadcast();

  Stream<WSMessage> get messageStream => _messageController.stream;
  Stream<bool> get connectionStream => _connectionController.stream;
  Stream<String> get errorStream => _errorController.stream;

  bool get isConnected => _channel != null;
  WebSocketChannel? get channel=>_channel;

  Future<void> connect(String host, int port) async {
    try {
      final uri = Uri.parse('ws://$host:$port');
      _channel = WebSocketChannel.connect(uri);

      _channel!.stream.listen(
            (message) {
          try {
            final wsMessage = WSMessage.decode(message as String);
            _messageController.add(wsMessage);
          } catch (e) {
            _errorController.add('Failed to parse message: $e');
          }
        },
        onDone: () {
          _channel = null;
          _connectionController.add(false);
        },
        onError: (error) {
          _channel = null;
          _connectionController.add(false);
          _errorController.add('Connection error: $error');
        },
      );

      _connectionController.add(true);
    } catch (e) {
      _errorController.add('Failed to connect: $e');
      rethrow;
    }
  }
  void disconnect() {
    _channel?.sink.close();
    _channel = null;
    _connectionController.add(false);
  }
  void dispose() {
    disconnect();
    _messageController.close();
    _connectionController.close();
    _errorController.close();
  }
}
