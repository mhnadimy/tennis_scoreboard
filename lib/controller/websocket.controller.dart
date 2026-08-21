import 'package:get/get.dart';

import '../components/websocket.server.dart';
import 'package:shared/shared.dart';

class WebSocketController extends GetxController {
  // نمونه از کلاس خودت (همون کد خودت)
  late final WebSocketClient _client;

  // متغیرهای قابل مشاهده در ویو
  final RxBool isConnected = false.obs;
  final RxList<WSMessage> messages = <WSMessage>[].obs;
  final RxString errorMessage = ''.obs;

  final Rx<MatchConfig?> _config = Rx<MatchConfig?>(null);
  final Rx<TennisScore?> _score = Rx<TennisScore?>(null);
  final Rx<MatchStats?> _stats = Rx<MatchStats?>(null);
  RxInt _currentServerId = 1.obs;

  MatchConfig? get matchConfig => _config.value;

  TennisScore? get tennisScore => _score.value;

  MatchStats? get matchStats => _stats.value;

  RxBool _isMatchFinished = false.obs;

  RxBool get isMatchFinished => _isMatchFinished;


  int get serverId => _currentServerId.value;

  @override
  void onInit() {
    super.onInit();
    _client = WebSocketClient();

    _client.connectionStream.listen((connected) {
      isConnected.value = connected;
    });
    _client.messageStream.listen((message) {
      messages.add(message);
      _handleMessage(message);
    });

    _client.errorStream.listen((error) {
      errorMessage.value = error;
    });
  }

  void _handleMessage(WSMessage message) {
    switch (message.type) {
      case MessageType.matchSetup:
        _config.value = MatchConfig.fromJson(message.data!);
        _isMatchFinished.value = false;
        break;
      case MessageType.scoreUpdate:
        final data = message.data!;
        _score.value = TennisScore.fromJson(
          data['score'] as Map<String, dynamic>,
        );
        _currentServerId.value = data['serverId'] as int;
        break;
      case MessageType.matchStats:
        _stats.value = MatchStats.fromJson(message.data!);
        print("update");
        break;
      case MessageType.error:
        print("Error detected");
        break;
      case MessageType.matchEnd:
        _isMatchFinished.value = true;
      case MessageType.pointRecorded:
        _stats.value = MatchStats.fromJson(message.data!['stats']);
        break;
      default:
        break;
    }
  }

  // متد اتصال
  Future<void> connectToServer(String host, int port) async {
    try {
      await _client.connect(host, port);
    } catch (e) {
      errorMessage.value = 'خطا در اتصال: $e';
    }
  }

  // متد قطع اتصال
  void disconnect() {
    _client.disconnect();
  }

  void sendMessage(WSMessage message) {
    if (_client.channel != null) {
      _client.channel!.sink.add(message.encode());
    }
  }

  void recordPoint({
    required int winnerId,
    required PointType pointType,
    required ServeNumber serveNumber,
    required int serverId,
    String? notes,
  }) {
    sendMessage(
      WSMessage.recordPointMessage(
        winnerId: winnerId,
        pointType: pointType,
        serveNumber: serveNumber,
        serverId: serverId,
        notes: notes,
      ),
    );
  }

  void setOnServPlayer(int playerId) {
    sendMessage(
      WSMessage(type: MessageType.setServer, data: {"serverId": playerId}),
    );
  }

  @override
  void onClose() {
    _client.dispose();
    super.onClose();
  }
}
