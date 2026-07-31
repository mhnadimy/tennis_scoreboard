import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tennis_scoreboard/controller/home.controller.dart';

import '../controller/websocket.controller.dart';

class StatisticView extends StatelessWidget{
  StatisticView({super.key});

  // final WebSocketController wsController = Get.find<WebSocketController>();
  final HomeController controller = Get.find<HomeController>();
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Container(
        alignment: Alignment.center,
        color: const Color(0xFF1E1E1E),
        padding: const EdgeInsets.all(16),
        child: (Obx(()=>Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(onPressed: (){Get.back();}, icon: Icon(Icons.arrow_back_ios)),
            const SizedBox(height: 16),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildStatHeader(),
                  const Divider(color: Colors.grey),
                  _buildStatRow('Aces', controller.wsController.matchStats?.player1Stats.aces,
                      controller.wsController.matchStats?.player2Stats.aces),
                  _buildStatRow('Winners', controller.wsController.matchStats?.player1Stats.winners,
                      controller.wsController.matchStats?.player2Stats.winners),
                  _buildStatRow('Unforced Errors',
                      controller.wsController.matchStats?.player1Stats.unforcedErrors,
                      controller.wsController.matchStats?.player2Stats.unforcedErrors),
                  _buildStatRow('Forced Errors',
                      controller.wsController.matchStats?.player1Stats.forcedErrors,
                      controller.wsController.matchStats?.player2Stats.forcedErrors),
                  _buildStatRow('Double Faults',
                      controller.wsController.matchStats?.player1Stats.doubleFaults,
                      controller.wsController.matchStats?.player2Stats.doubleFaults),
                  const Divider(color: Colors.grey),
                  _buildStatRow(
                      '1st Serve %',
                      '${controller.wsController.matchStats?.player1Stats.firstServePercentage.round()}%',
                      '${controller.wsController.matchStats?.player2Stats.firstServePercentage.round()}%'),
                  _buildStatRow(
                      '1st Serve Pts Won',
                      '${controller.wsController.matchStats?.player1Stats.firstServePointsWonPercentage.round()}%',
                      '${controller.wsController.matchStats?.player2Stats.firstServePointsWonPercentage.round()}%'),
                  _buildStatRow(
                      '2nd Serve %',
                      '${controller.wsController.matchStats?.player1Stats.secondServePercentage.round()}%',
                      '${controller.wsController.matchStats?.player2Stats.secondServePercentage.round()}%'),
                  _buildStatRow(
                      '2nd Serve Pts Won',
                      '${controller.wsController.matchStats?.player1Stats.secondServePointsWonPercentage.round()}%',
                      '${controller.wsController.matchStats?.player2Stats.secondServePointsWonPercentage.round()}%'),
                  const Divider(color: Colors.grey),
                  _buildStatRow('Net Points Won',
                      controller.wsController.matchStats?.player1Stats.netPointsWon,
                      controller.wsController.matchStats?.player2Stats.netPointsWon),
                  _buildStatRow('Break Points',
                      '${controller.wsController.matchStats?.player1Stats.breakPointsWon}/${controller.wsController.matchStats?.player1Stats.breakPointsTotal}',
                      '${controller.wsController.matchStats?.player2Stats.breakPointsWon}/${controller.wsController.matchStats?.player2Stats.breakPointsTotal}'),
                  const SizedBox(height: 8),
                  _buildTotalPointsRow(),
                ],
              ),
            ),
          ],
        ))),
      )),
    );
  }

  Widget _buildStatHeader() {
    return Row(
      children: [
        Expanded(
          child: Text(
            controller.wsController.matchConfig!.player1.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF2196F3),
              fontSize: 13,
            ),
          ),
        ),
        const SizedBox(
          width: 120,
          child: Center(
            child: Text('',
                style: TextStyle(fontSize: 12, color: Colors.grey)),
          ),
        ),
        Expanded(
          child: Text(
            controller.wsController.matchConfig!.player2.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF9C27B0),
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatRow(String label, dynamic p1Value, dynamic p2Value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '$p1Value',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(
            width: 120,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ),
          Expanded(
            child: Text(
              '$p2Value',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalPointsRow() {
    final totalPoints = controller.wsController.matchStats?.points.length;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.sports_tennis, size: 16, color: Colors.grey),
          const SizedBox(width: 8),
          Text(
            'Total Points: $totalPoints',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
