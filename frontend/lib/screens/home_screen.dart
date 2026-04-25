import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7FA6D9),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 🎮 TITLE
            const Text(
              "Color Dash\nArena",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 50),

            // ▶️ PLAY BUTTON (langsung quick play)
            buildButton(
              context,
              text: "PLAY",
              icon: Icons.play_arrow,
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  "/game",
                  arguments: {
                    "playerCount": 2,
                    "mode": "local",
                  },
                );
              },
            ),

            const SizedBox(height: 20),

            // 👥 MULTIPLAYER
            buildButton(
              context,
              text: "Multiplayer",
              icon: Icons.group,
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  "/multiplayer",
                );
              },
            ),

            const SizedBox(height: 20),

            // ⚙️ SETTINGS
            buildButton(
              context,
              text: "Settings",
              icon: Icons.settings,
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  "/settings",
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // 🔘 BUTTON CUSTOM
  Widget buildButton(
    BuildContext context, {
    required String text,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 220,
      height: 50,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey[300],
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(
          text,
          style: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}