import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tennis_scoreboard/controller/settingController.dart';

import '../components/config.provider.dart';

class ConfigController extends GetxController {
  final provider = ConfigProvider();
  // به جای TextEditingController از RxString استفاده کنید
  final RxString serverAddress = ''.obs;
  final TextEditingController hostController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getServer();
    // هر وقت serverAddress تغییر کرد، hostController را به‌روز کن
    ever(serverAddress, (String value) {
      hostController.text = value;
    });
  }

  getServer() async {
    final serv = await provider.getServer();
    if (serv != null) {
      serverAddress.value = serv; // این کار باعث می‌شود ever اجرا شود و hostController به‌روز شود
    }
  }

  setServer() async {
    if (hostController.text.isNotEmpty) {
      await provider.setServer(hostController.text);
      serverAddress.value = hostController.text; // هم‌اهنگ‌سازی
      final SettingsController stg = Get.find();
      stg.load();
    }
  }
// ...
}