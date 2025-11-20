# 💻 Code Snippets & Examples - Smart Home Dashboard

This document provides common code patterns and examples used throughout the Smart Home Dashboard application.

---

## Table of Contents

1. [Device Model Examples](#device-model-examples)
2. [Widget Building Patterns](#widget-building-patterns)
3. [Navigation Examples](#navigation-examples)
4. [State Management Examples](#state-management-examples)
5. [UI Building Patterns](#ui-building-patterns)
6. [Styling & Theming](#styling--theming)

---

## Device Model Examples

### Creating Devices

```dart
// Simple device creation
Device light = Device(
  id: '1',
  name: 'Living Room Light',
  type: DeviceType.light,
  room: 'Living Room',
  isOn: true,
  brightness: 75,
);

// Using default values
Device fan = Device(
  id: '2',
  name: 'Bedroom Fan',
  type: DeviceType.fan,
  room: 'Bedroom',
);
// isOn defaults to false, brightness to 50

// Using copyWith for immutable updates
Device updatedFan = fan.copyWith(
  isOn: true,
  brightness: 80,
);
```

### Working with Device Types

```dart
// Get display name
String typeName = DeviceType.light.displayName;  // "Light"
String typeName = DeviceType.fan.displayName;    // "Fan"

// Get icon emoji
String icon = DeviceType.light.iconPath;         // "💡"
String icon = DeviceType.fan.iconPath;           // "🌀"

// Using switch with device type
switch (device.type) {
  case DeviceType.light:
    print('Controlling light brightness');
    break;
  case DeviceType.fan:
    print('Controlling fan speed');
    break;
  case DeviceType.airConditioner:
    print('Controlling AC temperature');
    break;
  case DeviceType.securityCamera:
    print('Managing camera settings');
    break;
}
```

### Getting Status Text

```dart
// Get formatted status string
String status = device.getStatusText();
// Output examples:
// "Living Room Light is ON" (when off)
// "Light is ON - Brightness: 75%" (when on, for light)
// "Fan is ON - Speed: 50%" (when on, for fan)
// "AC is ON - Temperature: 24°C" (when on, for AC)
```

---

## Widget Building Patterns

### Building a Custom Card

```dart
// Example from DeviceCard
Widget buildDeviceCard(Device device) {
  return Card(
    elevation: AppElevation.md,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppBorderRadius.lg),
    ),
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          // Icon row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Icon container
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: device.isOn 
                    ? AppColors.primaryLight.withOpacity(0.2)
                    : AppColors.grey200,
                  borderRadius: BorderRadius.circular(AppBorderRadius.md),
                ),
                child: Text(device.type.iconPath, style: const TextStyle(fontSize: 28)),
              ),
              // Toggle switch
              Switch(
                value: device.isOn,
                onChanged: (value) { /* handle toggle */ },
              ),
            ],
          ),
          // Device name and room
          const SizedBox(height: AppSpacing.md),
          Text(device.name, style: AppTypography.titleMedium),
          Text(device.room, style: AppTypography.bodySmall),
        ],
      ),
    ),
  );
}
```

### Building Form Fields

```dart
// Text input field
TextField(
  controller: _nameController,
  decoration: InputDecoration(
    hintText: 'Enter device name',
    prefixIcon: const Icon(Icons.devices),
    suffixIcon: _nameController.text.isEmpty
      ? null
      : IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => _nameController.clear(),
        ),
  ),
)

// Dropdown field
Container(
  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
  decoration: BoxDecoration(
    color: AppColors.grey100,
    borderRadius: BorderRadius.circular(AppBorderRadius.md),
    border: Border.all(color: AppColors.grey300),
  ),
  child: DropdownButton<DeviceType>(
    value: _selectedType,
    isExpanded: true,
    underline: const SizedBox(),
    items: DeviceType.values.map((type) {
      return DropdownMenuItem(
        value: type,
        child: Row(
          children: [
            Text(type.iconPath, style: const TextStyle(fontSize: 20)),
            const SizedBox(width: AppSpacing.md),
            Text(type.displayName),
          ],
        ),
      );
    }).toList(),
    onChanged: (value) {
      if (value != null) {
        setState(() => _selectedType = value);
      }
    },
  ),
)

// Toggle switch
Switch(
  value: _isDeviceOn,
  onChanged: (value) {
    setState(() => _isDeviceOn = value);
  },
)

// Slider
Slider(
  value: _brightness.toDouble(),
  min: 0,
  max: 100,
  divisions: 10,
  label: '${_brightness}%',
  onChanged: (value) {
    setState(() => _brightness = value.toInt());
  },
)
```

---

## Navigation Examples

### Push to New Screen

```dart
// Navigate to device details
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DeviceDetailsScreen(
      device: device,
      onDeviceUpdate: (updatedDevice) {
        setState(() {
          // Update device in list
          final index = devices.indexWhere((d) => d.id == updatedDevice.id);
          if (index != -1) {
            devices[index] = updatedDevice;
          }
        });
      },
    ),
  ),
);

// Navigate to add device screen
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => AddDeviceScreen(
      onDeviceAdded: (newDevice) {
        setState(() => devices.add(newDevice));
        Navigator.pop(context);
      },
    ),
  ),
);
```

### Pop Back to Previous Screen

```dart
// Simple pop
Navigator.pop(context);

// Pop with result
Navigator.pop(context, updatedDevice);

// Pop multiple screens
for (int i = 0; i < 2; i++) {
  Navigator.pop(context);
}
```

### Handling Navigation Results

```dart
// Awaiting result from pushed screen
final result = await Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const MyScreen(),
  ),
);

if (result != null) {
  // Handle returned data
  setState(() {
    devices.add(result);
  });
}
```

---

## State Management Examples

### Basic State Update with setState

```dart
void _toggleDevice(String deviceId) {
  setState(() {
    final index = devices.indexWhere((d) => d.id == deviceId);
    if (index != -1) {
      devices[index] = devices[index].copyWith(
        isOn: !devices[index].isOn,
      );
    }
  });
}

// Call from widget
onTap: () => _toggleDevice(device.id)
```

### Complex State Updates

```dart
void _updateDeviceBrightness(String deviceId, int brightness) {
  setState(() {
    final index = devices.indexWhere((d) => d.id == deviceId);
    if (index != -1) {
      final device = devices[index];
      
      // Calculate appropriate values based on type
      int newBrightness = brightness.clamp(0, 100);
      
      devices[index] = device.copyWith(
        brightness: newBrightness,
      );
    }
  });
}
```

### Adding New Items

```dart
void _addDevice(Device newDevice) {
  setState(() {
    devices.add(newDevice);
  });
  
  // Show feedback
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('${newDevice.name} added successfully!'),
      backgroundColor: AppColors.successColor,
      duration: const Duration(seconds: 2),
    ),
  );
  
  // Navigate back
  Navigator.pop(context);
}
```

### Removing Items (Future Extension)

```dart
void _deleteDevice(String deviceId) {
  setState(() {
    devices.removeWhere((d) => d.id == deviceId);
  });
  
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Device removed')),
  );
}
```

---

## UI Building Patterns

### Building Responsive GridView

```dart
// Responsive grid based on screen size
final isMobile = MediaQuery.of(context).size.width < 600;
final crossAxisCount = isMobile ? 2 : 3;

GridView.builder(
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: crossAxisCount,
    childAspectRatio: 0.9,
    crossAxisSpacing: AppSpacing.md,
    mainAxisSpacing: AppSpacing.md,
  ),
  itemCount: devices.length,
  itemBuilder: (context, index) {
    return DeviceCard(
      device: devices[index],
      onToggle: () => _toggleDevice(devices[index].id),
      onTap: () => _navigateToDetails(devices[index]),
    );
  },
)
```

### Building Gradient Background

```dart
Container(
  padding: const EdgeInsets.all(AppSpacing.md),
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [
        AppColors.primaryColor,
        AppColors.primaryDark,
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    borderRadius: BorderRadius.circular(AppBorderRadius.lg),
    boxShadow: [
      BoxShadow(
        color: AppColors.primaryColor.withOpacity(0.3),
        blurRadius: 8,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  child: const Text('Gradient Background'),
)
```

### Building Animated Card

```dart
class AnimatedCard extends StatefulWidget {
  final Widget child;

  const AnimatedCard({required this.child});

  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scale = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}
```

### Building Info Tile

```dart
Widget buildInfoTile(
  String label,
  String value,
  IconData icon,
) {
  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.md,
    ),
    decoration: BoxDecoration(
      color: AppColors.grey100,
      borderRadius: BorderRadius.circular(AppBorderRadius.md),
    ),
    child: Row(
      children: [
        Icon(icon, color: AppColors.primaryColor, size: 20),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTypography.bodySmall),
              const SizedBox(height: AppSpacing.xs),
              Text(value, style: AppTypography.bodyMedium),
            ],
          ),
        ),
      ],
    ),
  );
}
```

---

## Styling & Theming

### Using Theme Constants

```dart
// Colors
backgroundColor: AppColors.primaryColor,
borderColor: AppColors.grey300,
textColor: AppColors.black,

// Typography
style: AppTypography.headlineMedium,
style: AppTypography.bodySmall,

// Spacing
padding: const EdgeInsets.all(AppSpacing.md),
margin: const EdgeInsets.symmetric(vertical: AppSpacing.lg),

// Border radius
borderRadius: BorderRadius.circular(AppBorderRadius.lg),

// Elevation
elevation: AppElevation.md,
```

### Building Custom AppBar

```dart
AppBar(
  leading: IconButton(
    icon: const Icon(Icons.menu),
    onPressed: () { /* action */ },
  ),
  title: const Text('Smart Home Dashboard'),
  actions: [
    Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: CircleAvatar(
        backgroundColor: AppColors.primaryLight,
        child: const Icon(Icons.person, color: AppColors.white),
      ),
    ),
  ],
)
```

### Building Custom Button

```dart
ElevatedButton.icon(
  onPressed: _addDevice,
  icon: const Icon(Icons.add),
  label: const Text('Add Device'),
  style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryColor,
    foregroundColor: AppColors.white,
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.md,
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppBorderRadius.md),
    ),
  ),
)
```

### Building Status Container

```dart
Container(
  padding: const EdgeInsets.all(AppSpacing.md),
  decoration: BoxDecoration(
    color: device.isOn
      ? AppColors.successColor.withOpacity(0.1)
      : AppColors.grey100,
    borderRadius: BorderRadius.circular(AppBorderRadius.md),
    border: Border.all(
      color: device.isOn
        ? AppColors.successColor
        : AppColors.grey300,
    ),
  ),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            device.isOn ? 'Device is ON' : 'Device is OFF',
            style: AppTypography.titleMedium,
          ),
          Text(
            device.getStatusText(),
            style: AppTypography.bodySmall,
          ),
        ],
      ),
      Switch(value: device.isOn, onChanged: (_) { /* action */ }),
    ],
  ),
)
```

---

## Common Patterns

### Conditional Rendering

```dart
// Show widget only if condition is true
if (devices.isEmpty)
  Center(
    child: Text('No devices yet', style: AppTypography.headlineMedium),
  )
else
  GridView.builder(...)

// Spread operator for conditional lists
children: [
  Text('Always shown'),
  if (device.isOn)
    Text('Only when ON'),
  ...device.isOn ? [Text('Multiple')] : [],
]
```

### Input Validation

```dart
void _addDevice() {
  // Validate input
  if (_deviceNameController.text.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter a device name'),
        backgroundColor: AppColors.errorColor,
      ),
    );
    return;
  }

  // Proceed with adding device
  final newDevice = Device(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    name: _deviceNameController.text,
    type: _selectedType,
    room: _selectedRoom,
  );

  widget.onDeviceAdded(newDevice);
}
```

### MediaQuery for Responsive Design

```dart
// Get screen size
final screenWidth = MediaQuery.of(context).size.width;
final screenHeight = MediaQuery.of(context).size.height;

// Check device type
final isMobile = screenWidth < 600;
final isTablet = screenWidth >= 600 && screenWidth < 1024;
final isDesktop = screenWidth >= 1024;

// Check orientation
final isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

// Use in layout
children: isMobile
  ? [smallLayout()]
  : [largeLayout()]
```

---

## Performance Tips

### Efficient List Updates

```dart
// ❌ Avoid: Creates new list every time
setState(() {
  devices = devices.map((d) => d.id == id ? updated : d).toList();
});

// ✅ Prefer: Direct index modification
setState(() {
  final index = devices.indexWhere((d) => d.id == id);
  if (index != -1) {
    devices[index] = updated;
  }
});
```

### Avoid Unnecessary Rebuilds

```dart
// ❌ Avoid: Rebuilds entire tree
setState(() { /* any change */ });

// ✅ Prefer: Update only what changed
setState(() {
  devices[index] = devices[index].copyWith(isOn: !devices[index].isOn);
});
```

### Lazy Loading

```dart
GridView.builder(
  // ✅ Don't load all at once
  itemCount: devices.length,
  itemBuilder: (context, index) {
    return DeviceCard(device: devices[index]);
  },
)
```

---

## Conclusion

This document provides common patterns and examples used throughout the Smart Home Dashboard application. Use these as reference when:

- Modifying existing features
- Adding new functionality
- Extending the application
- Learning Flutter best practices

For more information, refer to the main README.md and FEATURES.md files.

---

**Happy coding! 🚀**
