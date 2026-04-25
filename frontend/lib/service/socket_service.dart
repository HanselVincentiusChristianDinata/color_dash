import 'package:socket_io_client/socket_io_client.dart' as IO;

class SocketService {
  late IO.Socket socket;

  void connect() {
    socket = IO.io('http://localhost:3000',
        IO.OptionBuilder().setTransports(['websocket']).build());

    socket.connect();
  }

  void joinRoom(String roomId) {
    socket.emit("join_room", {"roomId": roomId});
  }

  void move(String direction, String roomId) {
    socket.emit("move", {
      "roomId": roomId,
      "direction": direction
    });
  }
}