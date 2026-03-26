import 'package:flutter_test/flutter_test.dart';
import 'package:iot_rgb_light_control/features/dashboard/domain/iot_device.dart';

void main() {
  group('IoTDevice Model Tests', () {
    test('should create IoTDevice with default values', () {
      final device = IoTDevice(id: '1', name: 'Test Device');
      expect(device.isConnected, false);
      expect(device.currentColor, [255, 255, 255]);
    });

    test('copyWith should update fields correctly', () {
      final device = IoTDevice(id: '1', name: 'Test Device');
      final updated = device.copyWith(isConnected: true, name: 'New Name');
      expect(updated.isConnected, true);
      expect(updated.name, 'New Name');
      expect(updated.id, '1');
    });
  });
}
