import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared/shared.dart';
import 'package:tennis_scoreboard/controller/score.controller.dart';

class ScoreView extends StatelessWidget {
  ScoreView({super.key});

  final controller = Get.put(ScoreController());

  _playerNameCard(String name, Color color) {
    return Container(
      padding: EdgeInsets.all(4),
      margin: EdgeInsets.all(4),
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color,
      ),
      alignment: Alignment.center,
      child: Text(
        name,
        overflow: TextOverflow.ellipsis,
        style: Get.textTheme.headlineSmall?.copyWith(color: Colors.black),
      ),
    );
  }

  Widget _colTitle(String title, String sub) {
    return Column(
      spacing: 8,
      children: [
        Text(title, style: Get.textTheme.displaySmall),
        Text(sub, style: Get.textTheme.titleMedium),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(
              () => Container(
                margin: EdgeInsets.symmetric(horizontal: 12),
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: controller.wsController.isConnected.value
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ),
            Center(
              child: Image.asset(
                "assets/nova.png",
                color: Colors.white,
                width: 300,
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: Column(
                spacing: 12,
                children: [
                  Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: _playerNameCard(
                          controller.wsController.matchConfig?.player1.name ??
                              "",
                          Colors.blue,
                        ),
                      ),
                      Text("VS", style: Get.textTheme.headlineSmall),
                      Expanded(
                        child: _playerNameCard(
                          controller.wsController.matchConfig?.player2.name ??
                              "",
                          Colors.red,
                        ),
                      ),
                    ],
                  ),
                  Obx(() {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _colTitle(
                          controller.wsController.tennisScore!.player1Sets
                              .toString(),
                          "SETS",
                        ),
                        _colTitle(
                          controller.wsController.tennisScore!.player1Games
                              .toString()
                              .toString(),
                          "GAMES",
                        ),
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: Colors.green,
                          ),
                          child: Text(
                            "${controller.wsController.tennisScore?.pointsDisplay}",
                            style: Get.textTheme.displaySmall,
                          ),
                        ),
                        _colTitle(
                          controller.wsController.tennisScore!.player2Games
                              .toString(),
                          "GAMES",
                        ),
                        _colTitle(
                          controller.wsController.tennisScore!.player2Sets
                              .toString()
                              .toString(),
                          "SETS",
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                controller.wsController.recordPoint(
                  winnerId: controller.wsController.matchConfig!.player1.id,
                  pointType: PointType.ace,
                  serveNumber: ServeNumber.first,
                  serverId: controller.wsController.serverId,
                );
              },
              child: Text("Add Point"),
            ),
          ],
        ),
      ),
    );
  }
}
