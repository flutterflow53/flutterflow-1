# IoT RGB Light Control App

Production-grade mobile and backend application for controlling IoT RGB lights via voice commands and real-time UI synchronization.

## 🚀 Features

- **Voice-to-Color Engine**: Intelligent NLP-based extraction of colors and shades from natural language.
- **Real-time Sync**: UI background and IoT device state update instantly upon voice command.
- **Premium UI**: Modern Flutter app with glassmorphism, smooth animations, and adaptive themes.
- **Device Management**: Auto-discovery and pairing simulation for IoT devices.
- **Mock IoT Simulator**: A standalone Node.js script that simulates a real IoT device receiving commands.
- **Bonus**: Manual color picker, color history, and recent colors.

## 🧱 Architecture

### Mobile (Flutter)
- **Feature-based Clean Architecture**: Separated into domain, data, and presentation layers.
- **State Management**: Riverpod for robust and scalable state handling.
- **Service Layer**: Abstractions for AI processing, IoT communication, and backend interaction.

### Backend (Node.js/Express)
- **Clean Service Layer**: Business logic isolated in dedicated services.
- **Real-time Communication**: Socket.io for instant broadcasting of device updates.
- **AI Module**: Extensible JavaScript module for color mapping and NLP.

## 📦 Project Structure

```
iot_rgb_app/
├── ai_module/          # Core AI logic (Voice-to-Color)
├── backend/            # Node.js Express server & Mock Device
└── mobile/             # Flutter Application
```

## 🛠️ Setup Instructions

### Backend & AI Module
1. Navigate to `iot_rgb_app/backend`.
2. Install dependencies: `npm install`.
3. Start the server: `node src/index.js`.
4. (Optional) Start the mock IoT device: `node mock_iot_device.js`.

### Mobile App
1. Navigate to `iot_rgb_app/mobile`.
2. Install dependencies: `flutter pub get`.
3. Run the app: `flutter run`.

## 🧪 Running Tests
- **AI Module**: `node ai_module/test_nlp_service.js`
- **Flutter**: `cd mobile && flutter test`
- **Integration**: Start backend and run `curl` commands as shown in the deployment guide.

## 📜 License
MIT
