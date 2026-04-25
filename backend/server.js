const express = require("express");
const http = require("http");
const { Server } = require("socket.io");
const cors = require("cors");
const bodyParser = require("body-parser");
const bcrypt = require("bcrypt");
const jwt = require("jsonwebtoken");

const app = express();
app.use(cors());
app.use(bodyParser.json());

const server = http.createServer(app);
const io = new Server(server, {
  cors: { origin: "*" }
});

const PORT = 3000;
const SECRET_KEY = "secret123";

// 🧠 DATABASE SEMENTARA
let users = [];
let rooms = {};


// ======================
// 🔐 AUTH API
// ======================

// REGISTER
app.post("/register", async (req, res) => {
  const { email, password } = req.body;

  const existingUser = users.find(u => u.email === email);
  if (existingUser) {
    return res.status(400).json({ message: "User already exists" });
  }

  const hashedPassword = await bcrypt.hash(password, 10);

  users.push({
    email,
    password: hashedPassword
  });

  res.json({ message: "Register success" });
});


// LOGIN
app.post("/login", async (req, res) => {
  const { email, password } = req.body;

  const user = users.find(u => u.email === email);
  if (!user) {
    return res.status(400).json({ message: "User not found" });
  }

  const isMatch = await bcrypt.compare(password, user.password);
  if (!isMatch) {
    return res.status(400).json({ message: "Wrong password" });
  }

  const token = jwt.sign({ email: user.email }, SECRET_KEY);

  res.json({
    message: "Login success",
    token
  });
});


// ======================
// 🎮 GAME LOGIC
// ======================

function createGrid(size) {
  return Array.from({ length: size }, () =>
    Array.from({ length: size }, () => null)
  );
}

function getRandomColor() {
  const colors = ["red", "blue", "green", "yellow"];
  return colors[Math.floor(Math.random() * colors.length)];
}

function calculateScore(room) {
  let scores = {};

  room.grid.forEach(row => {
    row.forEach(cell => {
      if (cell) {
        scores[cell] = (scores[cell] || 0) + 1;
      }
    });
  });

  return scores;
}


// ======================
// ⚡ SOCKET.IO
// ======================

io.on("connection", (socket) => {
  console.log("User connected:", socket.id);

  // JOIN ROOM
  socket.on("join_room", ({ roomId }) => {
    socket.join(roomId);

    if (!rooms[roomId]) {
      rooms[roomId] = {
        players: [],
        grid: createGrid(20),
        started: false
      };
    }

    const room = rooms[roomId];

    // max 4 player
    if (room.players.length >= 4) return;

    const newPlayer = {
      id: socket.id,
      x: Math.floor(Math.random() * 20),
      y: Math.floor(Math.random() * 20),
      color: getRandomColor()
    };

    room.players.push(newPlayer);

    io.to(roomId).emit("update_state", room);

    // start game kalau >= 2 player
    if (room.players.length >= 2 && !room.started) {
      room.started = true;

      setTimeout(() => {
        const scores = calculateScore(room);
        io.to(roomId).emit("game_over", scores);
        delete rooms[roomId];
      }, 45000); // 45 detik
    }
  });

  // MOVE PLAYER
  socket.on("move", ({ roomId, direction }) => {
    const room = rooms[roomId];
    if (!room) return;

    const player = room.players.find(p => p.id === socket.id);
    if (!player) return;

    if (direction === "up") player.y--;
    if (direction === "down") player.y++;
    if (direction === "left") player.x--;
    if (direction === "right") player.x++;

    // 🔒 BATAS MAP
    player.x = Math.max(0, Math.min(19, player.x));
    player.y = Math.max(0, Math.min(19, player.y));

    // 🎨 WARNI GRID
    room.grid[player.y][player.x] = player.color;

    io.to(roomId).emit("update_state", room);
  });

  // DISCONNECT
  socket.on("disconnect", () => {
    console.log("Disconnected:", socket.id);

    for (let roomId in rooms) {
      rooms[roomId].players = rooms[roomId].players.filter(
        p => p.id !== socket.id
      );
    }
  });
});


// ======================
// 🚀 START SERVER
// ======================

server.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});