import 'package:flutter/material.dart';

// 🔐 AUTH
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';

// 🏠 MAIN FLOW
import 'screens/home_screen.dart';
import 'screens/multiplayer_screen.dart';
import 'screens/player_select.dart';
import 'screens/game_screen.dart';
import 'screens/result_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Dash Arena',
      debugShowCheckedModeBanner: false,

      // 🎨 THEME
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),

      // 📱 BIAR TAMPIL SEPERTI MOBILE DI DESKTOP
      builder: (context, child) {
        return Center(
          child: SizedBox(
            width: 400, // lebar seperti HP
            child: child,
          ),
        );
      },

      // 🚪 START APP
      initialRoute: "/login",

      // 🧭 ROUTES TANPA PARAMETER
      routes: {
        "/login": (context) => const LoginScreen(),
        "/register": (context) => const RegisterScreen(),
        "/home": (context) => const HomeScreen(),
        "/multiplayer": (context) => const MultiplayerScreen(),
        "/settings": (context) => const SettingsScreen(),
      },

      // 🔀 ROUTES DENGAN PARAMETER
      onGenerateRoute: (settings) {
        final args = settings.arguments;

        // 🧍 PLAYER SELECT
        if (settings.name == "/player_select") {
          if (args is Map && args["mode"] != null) {
            return MaterialPageRoute(
              builder: (_) => PlayerSelectScreen(
                mode: args["mode"],
              ),
            );
          }
        }

        // 🎮 GAME SCREEN
        if (settings.name == "/game") {
          if (args is Map &&
              args["playerCount"] != null &&
              args["mode"] != null) {
            return MaterialPageRoute(
              builder: (_) => GameScreen(
                playerCount: args["playerCount"],
                mode: args["mode"],
              ),
            );
          }
        }

        // 🏁 RESULT SCREEN
        if (settings.name == "/result") {
          if (args is Map &&
              args["scores"] != null &&
              args["playerCount"] != null &&
              args["mode"] != null) {
            return MaterialPageRoute(
              builder: (_) => ResultScreen(
                scores: args["scores"],
                playerCount: args["playerCount"],
                mode: args["mode"],
              ),
            );
          }
        }

        // ❌ FALLBACK (kalau route error)
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text(
                "Route tidak ditemukan / parameter tidak lengkap",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        );
      },
    );
  }
}