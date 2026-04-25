import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  final Map<String, int> scores;
  final int playerCount;
  final String mode;

  const ResultScreen({
    super.key,
    required this.scores,
    required this.playerCount,
    required this.mode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Result")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          const Text(
            "Game Over",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          ...scores.entries.map((e) {
            return Text("${e.key} : ${e.value}");
          }),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                "/home",
                (route) => false,
              );
            },
            child: const Text("Back to Home"),
          )
        ],
      ),
    );
  }
}