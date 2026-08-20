import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tennis_scoreboard/controller/settingController.dart';

class ConfigController extends GetxController {
  final SettingsController settingsCtrl = Get.find();
  TextEditingController hostController = TextEditingController();

  @override void onInit() {
    super.onInit();
    hostController.text = settingsCtrl.serverAddress.value; // Bind directly
  }

  void setServer() async {
    if(hostController.text.isNotEmpty) {
      await settingsCtrl.provider.setServer(hostController.text);
      settingsCtrl.serverAddress.value = hostController.text; // UPDATE reactive state
      Get.snackbar("Success", "Saved");
    }
  }
}