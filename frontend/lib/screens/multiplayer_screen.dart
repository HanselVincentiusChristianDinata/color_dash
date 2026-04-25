import 'package:flutter/material.dart';

class MultiplayerScreen extends StatefulWidget {
  const MultiplayerScreen({super.key});

  @override
  State<MultiplayerScreen> createState() => _MultiplayerScreenState();
}

class _MultiplayerScreenState extends State<MultiplayerScreen> {
  String selectedMode = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF7FA6D9),
      appBar: AppBar(
        title: const Text("Multiplayer Mode"),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Center( // ✅ biar center beneran
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // 🏠 LOCAL
              buildOption(
                text: "Local Multiplayer",
                icon: Icons.home,
                value: "local",
              ),

              const SizedBox(height: 20),

              // 🌐 ONLINE
              buildOption(
                text: "Online Multiplayer",
                icon: Icons.public,
                value: "online",
              ),

              const SizedBox(height: 40),

              // ▶️ NEXT BUTTON
              SizedBox(
                width: 200,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[600],
                  ),
                  onPressed: selectedMode.isEmpty
                      ? null
                      : () {
                          Navigator.pushNamed(
                            context,
                            "/player_select",
                            arguments: {
                              "mode": selectedMode,
                            },
                          );
                        },
                  child: const Text(
                    "Next",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔘 OPTION BUTTON
  Widget buildOption({
    required String text,
    required IconData icon,
    required String value,
  }) {
    bool isSelected = selectedMode == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMode = value;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 260,
        height: 60,
        decoration: BoxDecoration(
          color: isSelected ? Colors.green[300] : Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.transparent,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.black),
            const SizedBox(width: 10),
            Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}