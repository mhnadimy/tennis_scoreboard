import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared/shared.dart';
import 'package:tennis_scoreboard/controller/settingController.dart';
import 'package:tennis_scoreboard/controller/websocket.controller.dart';

class ScoreController extends GetxController {
  final WebSocketController wsController = Get.find<WebSocketController>();
  final SettingsController settingsCtrl = Get.find<SettingsController>();
  bool _isReconnecting = false;
  int reconnectCount = 0;
  RxList<PointType> pointTypes = <PointType>[
    PointType.ace,
    PointType.winner,
    PointType.serviceWinner,
    PointType.returnWinner,
    PointType.unforcedError,
    PointType.forcedError,
    PointType.doubleFault,
    PointType.netPointWon,
    PointType.netPointLost,
    PointType.other,
  ].obs;

  Rx<PointType?> selectedPoint = Rx<PointType?>(null);
  Rx<ServeNumber> serveNumber = ServeNumber.first.obs;
  RxInt winnerId = 0.obs;


  @override
  void dispose() {
    super.dispose();
  }

  @override
  void onInit() {
    super.onInit();
    ever(wsController.isConnected, (bool connected) {
      if (!connected && !_isReconnecting) {
        _isReconnecting = true;
        Future.delayed(Duration(seconds: 3), () {
          // ★ از آدرس ذخیره‌شده استفاده کنید ★
          String address = settingsCtrl.serverAddress.value;
          if (address.isNotEmpty) {
            wsController.connectToServer(address, 8080);
          } else {
            // اگر آدرسی ذخیره نشده، شاید بهتر باشد کاربر را به صفحه تنظیمات هدایت کنید
            Get.snackbar('خطا', 'آدرس سرور تنظیم نشده است');
          }
          _isReconnecting = false;
        });
      }
    });
  }


  void setServer(ServeNumber serve) {
    serveNumber.value = serve;
  }

  void setWinnerId(int id) {
    winnerId.value = id;
  }

  void selcetPoint(PointType type) {
    selectedPoint.value = type;
    print(selectedPoint.value);
  }

  Color getPointTypeColor(PointType type) {
    switch (type) {
      case PointType.ace:
        return Colors.green;
      case PointType.winner:
        return Colors.blue;
      case PointType.unforcedError:
        return Colors.red;
      case PointType.forcedError:
        return Colors.orange;
      case PointType.doubleFault:
        return Colors.deepPurple;
      case PointType.serviceWinner:
        return Colors.teal;
      case PointType.returnWinner:
        return Colors.indigo;
      case PointType.netPointWon:
        return Colors.cyan;
      case PointType.netPointLost:
        return Colors.pink;
      case PointType.other:
        return Colors.grey;
    }
  }

  void recordPoint() {
    wsController.recordPoint(
      winnerId: winnerId.value,
      pointType: selectedPoint.value!,
      serveNumber: serveNumber.value,
      serverId: wsController.serverId,
    );
  }

  void undoPoint() {
    wsController.sendMessage(WSMessage.undoPointMessage());
  }
}
