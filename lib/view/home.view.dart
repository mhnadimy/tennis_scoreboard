import 'dart:io';

import 'package:flutter/material.dart';
import 'package:tennis_scoreboard/controller/home.controller.dart';
import 'package:tennis_scoreboard/widgets/disconnect.widget.dart';
import 'package:get/get.dart';

import 'config.view.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Get.dialog(
                AlertDialog.adaptive(
                  title: Text("Information"),
                  icon: Icon(Icons.info_outline),
                  content: Column(
                    children: [
                      Text(
                        "Server Address : ${controller.settingsCtrl.serverAddress.value}",
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text("Close"),
                    ),
                  ],
                ),
              );
            },
            icon: Icon(Icons.info_outline),
          ),
          IconButton(
            onPressed: () {
              showDialog(
                context: Get.context!,
                builder: (context) => ConfigView(),
              );
            },
            icon: Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Obx(
          () => controller.isConnected.value
              ? Column(
                  spacing: 30,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Image.asset(
                        "assets/nova.png",
                        color: Colors.white,
                        width: 300,
                      ),
                    ),
                    controller.wsController.matchConfig != null
                        ? Column(
                            spacing: 8,
                            children: [
                              if (Platform.isAndroid || Platform.isIOS)
                                ElevatedButton.icon(
                                  onPressed: () {
                                    if (controller.wsController.matchConfig !=
                                        null) {
                                      Get.toNamed("/score");
                                    }
                                  },
                                  icon: const Icon(Icons.sports_tennis),
                                  label: const Text('Start Match'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF2196F3),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 32,
                                      vertical: 16,
                                    ),
                                  ),
                                ),

                              if (Platform.isMacOS || Platform.isWindows)
                                ElevatedButton.icon(
                                  onPressed: () {},
                                  label: Text("ScoreBoard"),
                                  icon: Icon(Icons.sports_tennis),
                                  style: ElevatedButton.styleFrom(
                                    // backgroundColor: const Color(0xFF2196F3),
                                    backgroundColor: Colors.blue,
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 32,
                                      vertical: 16,
                                    ),
                                  ),
                                ),

                              ElevatedButton.icon(
                                onPressed: () {
                                  if (controller.wsController.matchConfig !=
                                      null) {
                                    Get.toNamed("/statistic");
                                  }
                                },
                                icon: const Icon(Icons.bar_chart),
                                label: const Text('Match Statistic'),
                                style: ElevatedButton.styleFrom(
                                  // backgroundColor: const Color(0xFF2196F3),
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 32,
                                    vertical: 16,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            spacing: 10,
                            children: [
                              Text(
                                "Looking For Match",
                                style: Get.textTheme.bodyMedium,
                              ),
                              CircularProgressIndicator.adaptive(),
                            ],
                          ),
                  ],
                )
              : DisconnectWidget(),
        ),
      ),
    );
  }
}
