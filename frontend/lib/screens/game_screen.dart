import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class GameScreen extends StatefulWidget {
  final int playerCount;
  final String mode;

  const GameScreen({
    super.key,
    required this.playerCount,
    required this.mode,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late IO.Socket socket;

  List<List<String>> grid = List.generate(
    10,
    (_) => List.generate(10, (_) => ""),
  );

  @override
  void initState() {
    super.initState();

    if (widget.mode == "online") {
      connectSocket();
    }
  }

  void connectSocket() {
    socket = IO.io(
      "http://10.0.2.2:3000",
      IO.OptionBuilder().setTransports(['websocket']).build(),
    );

    socket.onConnect((_) {
      print("CONNECTED");
      socket.emit("join_room", {"roomId": "room1"});
    });

    socket.on("update_state", (data) {
      setState(() {
        grid = List<List<String>>.from(
          data["grid"].map((row) => List<String>.from(row)),
        );
      });
    });

    socket.on("game_over", (data) {
      Navigator.pushNamed(
        context,
        "/result",
        arguments: {
          "scores": Map<String, int>.from(data),
          "playerCount": widget.playerCount,
          "mode": widget.mode,
        },
      );
    });
  }

  void move(String direction) {
    if (widget.mode == "online") {
      socket.emit("move", {
        "roomId": "room1",
        "direction": direction,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Game (${widget.playerCount} Players)"),
      ),
      body: Column(
        children: [

          // 🟩 GRID
          Expanded(
            child: GridView.builder(
              itemCount: 100,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 10,
              ),
              itemBuilder: (_, index) {
                int row = index ~/ 10;
                int col = index % 10;

                return Container(
                  margin: const EdgeInsets.all(1),
                  color: grid[row][col] == "red"
                      ? Colors.red
                      : grid[row][col] == "blue"
                          ? Colors.blue
                          : Colors.grey[300],
                );
              },
            ),
          ),

          // 🎮 CONTROL
          Column(
            children: [
              ElevatedButton(
                onPressed: () => move("up"),
                child: const Text("↑"),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => move("left"),
                    child: const Text("←"),
                  ),
                  ElevatedButton(
                    onPressed: () => move("right"),
                    child: const Text("→"),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () => move("down"),
                child: const Text("↓"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}