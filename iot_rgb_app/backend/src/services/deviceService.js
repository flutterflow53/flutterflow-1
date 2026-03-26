class DeviceService {
  constructor() {
    this.devices = [
      { id: 'iot-light-001', name: 'Living Room Light', status: 'online', color: [255, 255, 255] },
      { id: 'iot-light-002', name: 'Bedroom Light', status: 'offline', color: [0, 0, 0] }
    ];
  }

  getAllDevices() {
    return this.devices;
  }

  getDeviceById(id) {
    return this.devices.find(d => d.id === id);
  }

  updateDeviceColor(id, rgb) {
    const device = this.getDeviceById(id);
    if (device) {
      device.color = rgb;
      device.lastUpdated = new Date();
      return true;
    }
    return false;
  }
}

module.exports = new DeviceService();
