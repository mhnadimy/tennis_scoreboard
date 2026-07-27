import 'package:get/get.dart';
import 'package:tennis_scoreboard/controller/websocket.controller.dart';

class ScoreController extends GetxController {
  final WebSocketController wsController = Get.find<WebSocketController>();
  bool _isReconnecting = false;

  @override
  void onInit() {
    super.onInit();
    ever(wsController.isConnected, (bool connected) {
      if (!connected && !_isReconnecting) {
        _isReconnecting = true;
        Future.delayed(Duration(seconds: 3), () {
          wsController.connectToServer("localhost", 8080);
          _isReconnecting = false;
        });
      }
    });
  }
}