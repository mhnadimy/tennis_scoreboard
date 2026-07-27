import 'package:flutter/material.dart';
import 'package:tennis_scoreboard/controller/home.controller.dart';
import 'package:tennis_scoreboard/widgets/disconnect.widget.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    controller.wsController.matchConfig != null ? ElevatedButton.icon(
                      onPressed: () {
                        if(controller.wsController.matchConfig != null){
                          Get.offAndToNamed("/score");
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
                    ) : Column(
                      spacing: 10,
                      children: [
                        Text("Looking For Match",style: Get.textTheme.bodyMedium,),
                        CircularProgressIndicator.adaptive()
                      ],
                    )
                  ],
                )
              : DisconnectWidget(),
        ),
      ),
    );
  }
}
