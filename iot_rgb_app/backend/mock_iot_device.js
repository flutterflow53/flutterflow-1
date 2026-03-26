const io = require('socket.io-client');

const SOCKET_URL = 'http://localhost:3000';
const DEVICE_ID = 'iot-light-001';

console.log(`--- MOCK IoT DEVICE STARTING (${DEVICE_ID}) ---`);
const socket = io(SOCKET_URL);

socket.on('connect', () => {
  console.log('Connected to backend server as IoT device');
});

socket.on('deviceUpdate', (data) => {
  if (data.deviceId === DEVICE_ID) {
    console.log(`[IoT DEVICE] Received Command: Change color to ${data.name || 'custom'} | RGB: [${data.color}]`);
    // Simulate hardware response
    console.log(`[IoT DEVICE] LED state updated successfully.`);
  }
});

socket.on('disconnect', () => {
  console.log('Disconnected from backend server');
});

process.on('SIGINT', () => {
  socket.disconnect();
  process.exit();
});
