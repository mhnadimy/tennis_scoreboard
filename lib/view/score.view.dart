import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared/shared.dart';
import 'package:tennis_scoreboard/controller/score.controller.dart';

class ScoreView extends StatelessWidget {
  ScoreView({super.key});

  final controller = Get.put(ScoreController());

  _playerNameCard(String name, Color color, {bool serving = false}) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(4),
          margin: EdgeInsets.all(4),
          height: 50,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: color,
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (serving)
                Container(
                  margin: EdgeInsets.all(4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.greenAccent,
                    shape: BoxShape.circle,
                  ),
                ),
              Flexible(
                child: Text(
                  name,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: Get.textTheme.headlineSmall?.copyWith(
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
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
            // Server Connection Status
            Row(
              children: [
                IconButton(onPressed: (){
                  // Get.offAndToNamed("/");
                  Get.back();
                }, icon: Icon(Icons.arrow_back_ios)),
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
              ],
            ),
            // Logo
            Center(
              child: Image.asset(
                "assets/nova.png",
                color: Colors.white,
                width: 300,
              ),
            ),

            // ScoreBoard Section
            Container(
              margin: EdgeInsets.symmetric(vertical: 9),
              child: Column(
                spacing: 12,
                children: [
                  Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: Obx(
                          () => _playerNameCard(
                            controller.wsController.matchConfig!.player1.name,
                            Colors.blue,
                            serving:
                                controller.wsController.serverId ==
                                controller.wsController.matchConfig!.player1.id,
                          ),
                        ),
                      ),
                      Text("VS", style: Get.textTheme.headlineSmall),
                      Expanded(
                        child: Obx(
                          () => Container(
                            child: _playerNameCard(
                              controller.wsController.matchConfig!.player2.name,
                              Colors.red,
                              serving:
                                  controller.wsController.serverId ==
                                  controller
                                      .wsController
                                      .matchConfig!
                                      .player2
                                      .id,
                            ),
                          ),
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
            // Player Selection
            Padding(
              padding: EdgeInsets.all(8),
              child: Text("Winner :", style: Get.textTheme.titleMedium),
            ),
            Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      controller.setWinnerId(
                        controller.wsController.matchConfig!.player1.id,
                      );
                    },
                    child: Obx(() {
                      return _playerNameCard(
                        controller.wsController.matchConfig?.player1.name ?? "",
                        controller.winnerId.value ==
                                controller.wsController.matchConfig!.player1.id
                            ? Colors.blue.shade200
                            : Colors.grey,
                      );
                    }),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      controller.setWinnerId(
                        controller.wsController.matchConfig!.player2.id,
                      );
                    },
                    child: Obx(() {
                      return _playerNameCard(
                        controller.wsController.matchConfig?.player2.name ?? "",
                        controller.winnerId.value ==
                                controller.wsController.matchConfig!.player2.id
                            ? Colors.blue.shade200
                            : Colors.grey,
                      );
                    }),
                  ),
                ),
              ],
            ),
            // Serv Selection
            Padding(
              padding: EdgeInsets.all(8),
              child: Text("Serve :", style: Get.textTheme.titleMedium),
            ),
            Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      controller.setServer(ServeNumber.first);
                    },
                    child: Obx(() {
                      return _playerNameCard(
                        "1st Server",
                        controller.serveNumber.value == ServeNumber.first
                            ? Colors.blue.shade400
                            : Colors.grey,
                      );
                    }),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      controller.setServer(ServeNumber.second);
                    },
                    child: Obx(() {
                      return _playerNameCard(
                        "2nd Serve",
                        controller.serveNumber.value == ServeNumber.second
                            ? Colors.blue.shade400
                            : Colors.grey,
                      );
                    }),
                  ),
                ),
              ],
            ),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 6,
                ),
                itemCount: controller.pointTypes.length,
                itemBuilder: (context, index) {
                  final type = controller.pointTypes[index];
                  return GestureDetector(
                    onTap: () => controller.selcetPoint(type),
                    child: Obx(() {
                      final isSelected = controller.selectedPoint.value == type;
                      return Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? controller.getPointTypeColor(type)
                              : Colors.grey[800],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: controller.selectedPoint.value == type
                                ? Colors.white
                                : Colors.grey[600]!,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            type.displayName,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.grey,
                            ),
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: () async {
                      if (controller.wsController.isConnected.value) {
                        controller.recordPoint();
                      } else {
                        Get.snackbar(
                          "Connection Error",
                          "Can not connect to the server",
                        );
                      }
                    },
                    icon: const Icon(Icons.check, size: 16),
                    label: const Text('Record Point'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CAF50),
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey[700],
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 12,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      controller.undoPoint();
                    },
                    icon: const Icon(Icons.undo, size: 16),
                    label: const Text('Undo Point'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey[700],
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 12,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {
                      int changeId =
                          controller.wsController.serverId ==
                              controller.wsController.matchConfig!.player1.id
                          ? controller.wsController.matchConfig!.player2.id
                          : controller.wsController.matchConfig!.player1.id;

                      controller.wsController.setOnServPlayer(changeId);
                    },
                    icon: const Icon(Icons.change_circle_outlined, size: 16),
                    label: const Text('Change Serv'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey[700],
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
