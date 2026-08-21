import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tennis_scoreboard/controller/config.controller.dart';
import 'package:tennis_scoreboard/controller/home.controller.dart';
import 'package:tennis_scoreboard/controller/settingController.dart';
import 'package:tennis_scoreboard/view/config.view.dart';
import 'package:tennis_scoreboard/view/home.view.dart';
import 'package:tennis_scoreboard/view/matchStatistics.dart';
import 'package:tennis_scoreboard/view/score.view.dart';
import 'controller/websocket.controller.dart';

void main() {

  Get.put(SettingsController());
  Get.put(WebSocketController(), permanent: true);
  Get.put(ConfigController());
  Get.put(HomeController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: "/",
      title: "Nova Cup",
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF2196F3),
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF2196F3),
          secondary: Color(0xFF4CAF50),
          surface: Color(0xFF1E1E1E),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF121212),
          elevation: 0,
        ),
        cardColor: const Color(0xFF1E1E1E),
        dividerColor: Colors.grey,
      ),
      getPages: [
        GetPage(name: "/", page: ()=>HomeView()),
        GetPage(name: "/score", page: ()=>ScoreView()),
        GetPage(name: "/statistic", page: ()=>StatisticView()),
        GetPage(name: "/config", page: ()=>ConfigView())
      ],

    );
  }
}


