import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared/shared.dart';
import 'package:tennis_scoreboard/controller/settingController.dart';
import 'package:tennis_scoreboard/controller/websocket.controller.dart';

class ScoreController extends GetxController {
  final WebSocketController wsController = Get.find<WebSocketController>();
  final SettingsController settingsCtrl = Get.find<SettingsController>();

  // متغیرهای مربوط به reconnect
  bool _isReconnecting = false;
  int _reconnectAttempts = 0;
  static const int maxReconnectAttempts = 5; // حداکثر تلاش
  static const Duration reconnectDelay = Duration(seconds: 3);
  late final Worker _connectionWorker; // برای لغو شنونده

  // داده‌های امتیاز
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
  void onInit() {
    super.onInit();
    // ★ ثبت شنونده با ذخیره‌ی مرجع برای لغو بعدی ★
    _connectionWorker = ever(wsController.isConnected, _handleConnectionChange);
  }

  // ★ تابع جداگانه برای مدیریت تغییرات اتصال ★
  void _handleConnectionChange(bool connected) {

    // if (connected) {
    //   // اتصال برقرار است => ریست کردن شمارشگر تلاش‌ها
    //   _reconnectAttempts = 0;
    //   _isReconnecting = false;
    //   print('اتصال به سرور برقرار است.');
    //   return;
    // }
    //
    // print(connected);
    // اگر قطع است و در حال reconnect نیستیم و هنوز از حد مجاز تلاش نگذشته
    if (!connected && !_isReconnecting && _reconnectAttempts < maxReconnectAttempts) {
      print(connected);
      _isReconnecting = true;
      _reconnectAttempts++;
      print(_reconnectAttempts);

      // print('تلاش ${_reconnectAttempts} از $maxReconnectAttempts برای reconnect...');

      Future.delayed(reconnectDelay, () {
        // قبل از اتصال، دوباره چک کنیم که آیا هنوز کنترلر فعال است یا نه
        if (Get.isRegistered<ScoreController>()) {
          String address = settingsCtrl.serverAddress.value;
          if (address.isNotEmpty) {
            wsController.connectToServer(address, 8080);
          } else {
            Get.snackbar('خطا', 'آدرس سرور تنظیم نشده است');
          }
        }
        _isReconnecting = false;
      });
    } else if (_reconnectAttempts >= maxReconnectAttempts) {
      Get.offAndToNamed("/");
    }
  }

  // ★ در onClose شنونده را لغو می‌کنیم تا بعد از بسته شدن صفحه، reconnect نشود ★
  @override
  void onClose() {
    _connectionWorker.dispose();
    _isReconnecting = false;
    _reconnectAttempts = 0;
    super.onClose();
  }

  // بقیه متدها (setWinnerId, selectPoint, recordPoint, undoPoint, ...)
  void setWinnerId(int id) => winnerId.value = id;
  void selcetPoint(PointType type) {
    selectedPoint.value = type;
    print(selectedPoint.value);
  }
  void setServer(ServeNumber serve) => serveNumber.value = serve;

  Color getPointTypeColor(PointType type) {
    switch (type) {
      case PointType.ace: return Colors.green;
      case PointType.winner: return Colors.blue;
      case PointType.unforcedError: return Colors.red;
      case PointType.forcedError: return Colors.orange;
      case PointType.doubleFault: return Colors.deepPurple;
      case PointType.serviceWinner: return Colors.teal;
      case PointType.returnWinner: return Colors.indigo;
      case PointType.netPointWon: return Colors.cyan;
      case PointType.netPointLost: return Colors.pink;
      case PointType.other: return Colors.grey;
    }
  }

  void recordPoint() {
    if (selectedPoint.value == null) {
      Get.snackbar('خطا', 'لطفاً نوع امتیاز را انتخاب کنید');
      return;
    }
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