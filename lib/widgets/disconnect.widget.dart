import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tennis_scoreboard/components/config.provider.dart';
import 'package:tennis_scoreboard/controller/home.controller.dart';
import 'package:tennis_scoreboard/view/config.view.dart';

class DisconnectWidget extends StatelessWidget {
  DisconnectWidget({super.key});

  final ctrl = Get.find<HomeController>();

  Widget buildDisconnectedContent() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.wifi_off, size: 80, color: Colors.grey),
          const SizedBox(height: 24),
          const Text(
            'Not Connected',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Connect to the scoreboard server',
            style: TextStyle(color: Colors.grey[400]),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: () {
              ctrl.toggleConnect();
            },
            icon: const Icon(Icons.wifi),
            label: const Text('Connect'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2196F3),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            ),
          ),
          TextButton.icon(
            onPressed: () async {
              // ConfigProvider conf = ConfigProvider();
              // String? server = await conf.getServer();
              //   if(server != null){
              //     ctrl.changeServer(server);
              //     ctrl.connectToServer();
              //   }else{
                  // Get.toNamed("/config");
                  showDialog(
                    context: Get.context!,
                    builder: (context) => ConfigView(),
                  );

            },
            icon: const Icon(Icons.settings),
            label: Text("Config"),
          ),
          ElevatedButton(onPressed: ()async {
            ConfigProvider conf = ConfigProvider();
            print(await conf.getServer());
          }, child: Text("data"))
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return buildDisconnectedContent();
  }
}
