import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          const Text("Settings", style: TextStyle(fontSize: 24)),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, "/login");
            },
            child: const Text("Logout"),
          )
        ],
      ),
    );
  }
}