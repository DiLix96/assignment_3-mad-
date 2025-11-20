enum DeviceType {
  light,
  fan,
  airConditioner,
  securityCamera,
}

extension DeviceTypeExtension on DeviceType {
  String get displayName {
    switch (this) {
      case DeviceType.light:
        return 'Light';
      case DeviceType.fan:
        return 'Fan';
      case DeviceType.airConditioner:
        return 'Air Conditioner';
      case DeviceType.securityCamera:
        return 'Security Camera';
    }
  }

  String get iconPath {
    switch (this) {
      case DeviceType.light:
        return '💡';
      case DeviceType.fan:
        return '🌀';
      case DeviceType.airConditioner:
        return '❄️';
      case DeviceType.securityCamera:
        return '📷';
    }
  }
}

class Device {
  final String id;
  final String name;
  final DeviceType type;
  final String room;
  bool isOn;
  int brightness; // 0-100, used for lights and fans

  Device({
    required this.id,
    required this.name,
    required this.type,
    required this.room,
    this.isOn = false,
    this.brightness = 50,
  });

  String getStatusText() {
    if (!isOn) {
      return '$name is OFF';
    }

    switch (type) {
      case DeviceType.light:
        return 'Light is ON - Brightness: $brightness%';
      case DeviceType.fan:
        return 'Fan is ON - Speed: $brightness%';
      case DeviceType.airConditioner:
        return 'AC is ON - Temperature: ${20 + (brightness ~/ 10)}°C';
      case DeviceType.securityCamera:
        return 'Camera is ON - Recording';
    }
  }

  // Create a copy with modifications
  Device copyWith({
    String? id,
    String? name,
    DeviceType? type,
    String? room,
    bool? isOn,
    int? brightness,
  }) => Device(id: id ?? this.id, name: name ?? this.name, type: type ?? this.type, room: room ?? this.room, isOn: isOn ?? this.isOn, brightness: brightness ?? this.brightness);
}
