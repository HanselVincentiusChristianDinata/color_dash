import 'package:flutter/material.dart';

class PlayerSelectScreen extends StatefulWidget {
  final String mode;

  const PlayerSelectScreen({super.key, required this.mode});

  @override
  State<PlayerSelectScreen> createState() => _PlayerSelectScreenState();
}

class _PlayerSelectScreenState extends State<PlayerSelectScreen> {
  int selectedPlayers = 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7FA6D9),
      appBar: AppBar(
        title: const Text("Select Players"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          const Text(
            "Choose Players",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 30),

          // 🔘 PILIH JUMLAH PLAYER
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [2, 3, 4].map((num) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: ChoiceChip(
                  label: Text("$num Player"),
                  selected: selectedPlayers == num,
                  onSelected: (_) {
                    setState(() {
                      selectedPlayers = num;
                    });
                  },
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 40),

          // ▶️ START GAME
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                "/game",
                arguments: {
                  "playerCount": selectedPlayers,
                  "mode": widget.mode,
                },
              );
            },
            child: const Text("Start Game"),
          ),
        ],
      ),
    );
  }
}