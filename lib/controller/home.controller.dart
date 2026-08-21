import 'package:get/get.dart';
import 'package:tennis_scoreboard/controller/settingController.dart';
import 'package:tennis_scoreboard/controller/websocket.controller.dart';

class HomeController extends GetxController {
  final WebSocketController wsController = Get.find<WebSocketController>();

  // ★ گوش دادن به تغییرات SettingsController ★
  final SettingsController settingsCtrl = Get.find<SettingsController>();

  // دیگر نیازی به RxString server در اینجا نیست، چون از settingsCtrl استفاده می‌کنیم

  @override
  void onInit() {
    super.onInit();

    // ★ هر وقت در ConfigController دکمه ذخیره زده شود، اینجا اجرا می‌شود ★
    ever(settingsCtrl.serverAddress, (String newAddress) {
      if (newAddress.isNotEmpty) {
        _connectToNewServer(newAddress);
      }
    });

    // اگر هنگام باز شدن برنامه، قبلا آدرسی ذخیره شده بود، وصل شو
    if (settingsCtrl.serverAddress.value.isNotEmpty) {
      _connectToNewServer(settingsCtrl.serverAddress.value);
    }
  }

  void _connectToNewServer(String address) {
    // اگر قبلا متصل بود، اول قطع کن
    if (wsController.isConnected.value) {
      wsController.disconnect();
    }
    // اتصال به آدرس جدید
    wsController.connectToServer(address, 8080);
    print('اتصال به سرور جدید: $address');
  }

  void toggleConnect() {
    if (wsController.isConnected.value) {
      wsController.disconnect();
    } else {
      String addr = settingsCtrl.serverAddress.value;
      if (addr.isNotEmpty) {
        wsController.connectToServer(addr, 8080);
      } else {
        // Get.snackbar('خطا', 'لطفا ابتدا در صفحه تنظیمات آدرس را وارد کنید');
      }
    }
  }

  RxBool get isConnected => wsController.isConnected;

  // متد disconnect و ... به همان شکل قبلی
  void disconnect() => wsController.disconnect();
}