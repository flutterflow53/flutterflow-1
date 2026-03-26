import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/iot_device.dart';

final deviceListProvider = StateNotifierProvider<DeviceListNotifier, List<IoTDevice>>((ref) {
  return DeviceListNotifier();
});

class DeviceListNotifier extends StateNotifier<List<IoTDevice>> {
  DeviceListNotifier() : super([]) {
    _discoverDevices();
  }

  void _discoverDevices() async {
    // Simulate auto-discovery delay
    await Future.delayed(const Duration(seconds: 1));
    state = [
      IoTDevice(id: 'iot-light-001', name: 'Living Room Light'),
      IoTDevice(id: 'iot-light-002', name: 'Bedroom Light'),
      IoTDevice(id: 'iot-light-003', name: 'Kitchen Strip'),
    ];
  }

  void toggleConnection(String id) {
    state = [
      for (final device in state)
        if (device.id == id)
          device.copyWith(isConnected: !device.isConnected)
        else
          device
    ];
  }
}

final connectedDeviceProvider = Provider<IoTDevice?>((ref) {
  final devices = ref.watch(deviceListProvider);
  try {
    return devices.firstWhere((d) => d.isConnected);
  } catch (_) {
    return null;
  }
});
