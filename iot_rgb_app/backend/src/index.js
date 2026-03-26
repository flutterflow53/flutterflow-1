const express = require('express');
const bodyParser = require('body-parser');
const cors = require('cors');
const morgan = require('morgan');
const http = require('http');
const { Server } = require('socket.io');

const deviceService = require('./services/deviceService');
const colorService = require('./services/colorService');

const app = express();
const server = http.createServer(app);
const io = new Server(server, {
  cors: {
    origin: "*",
  }
});

app.use(cors());
app.use(morgan('dev'));
app.use(bodyParser.json());

// Routes
app.get('/api/devices', (req, res) => {
  res.json(deviceService.getAllDevices());
});

app.post('/api/voice-command', (req, res) => {
  const { command, deviceId } = req.body;

  const result = colorService.processVoiceCommand(command);

  if (result && deviceId) {
    deviceService.updateDeviceColor(deviceId, result.rgb);
    // Broadcast update via Socket.io
    io.emit('deviceUpdate', { deviceId, color: result.rgb, name: result.name });
    return res.json({ success: true, ...result });
  }

  res.status(400).json({ success: false, message: result ? 'Device ID required' : 'Color not recognized' });
});

app.get('/api/history', (req, res) => {
  res.json(colorService.getHistory());
});

// Socket.io connection
io.on('connection', (socket) => {
  console.log('Client connected:', socket.id);

  socket.on('disconnect', () => {
    console.log('Client disconnected:', socket.id);
  });
});

const PORT = process.env.PORT || 3000;
server.listen(PORT, () => {
  console.log(`Backend server running on port ${PORT}`);
});

module.exports = server;
