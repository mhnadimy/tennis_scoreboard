import 'package:flutter/material.dart';
import 'package:tennis_scoreboard/widgets/disconnect.widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  final bool isConn = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: !isConn ? DisconnectWidget(): Column(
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
            ElevatedButton.icon(
              onPressed: (){},
              icon: const Icon(Icons.sports_tennis),
              label: const Text('Start Match'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2196F3),
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
