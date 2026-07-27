import 'package:get/get.dart';
import 'package:tennis_scoreboard/controller/websocket.controller.dart';

class HomeController extends GetxController {

  final WebSocketController wsController = Get.find<WebSocketController>();


  @override
  void onInit() {
    super.onInit();
    connectToServer();
  }
  void connectToServer() {
    wsController.connectToServer("localhost", 8080);
  }


  void disconnect() {
    wsController.disconnect();
  }


  void toggleConnect() {
    if (wsController.isConnected.value) {
      disconnect();
    } else {
      connectToServer();
    }
  }

  RxBool get isConnected => wsController.isConnected;
}