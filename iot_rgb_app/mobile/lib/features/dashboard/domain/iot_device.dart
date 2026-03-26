class IoTDevice {
  final String id;
  final String name;
  final bool isConnected;
  final List<int> currentColor;

  IoTDevice({
    required this.id,
    required this.name,
    this.isConnected = false,
    this.currentColor = const [255, 255, 255],
  });

  IoTDevice copyWith({
    String? id,
    String? name,
    bool? isConnected,
    List<int>? currentColor,
  }) {
    return IoTDevice(
      id: id ?? this.id,
      name: name ?? this.name,
      isConnected: isConnected ?? this.isConnected,
      currentColor: currentColor ?? this.currentColor,
    );
  }
}
