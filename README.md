# 🏠 Smart Home Dashboard - Flutter Application

A modern, responsive, and interactive Smart Home Dashboard mobile application that allows users to monitor and control various smart home devices (lights, fans, air conditioners, security cameras) with an intuitive user interface.

## 📋 Project Overview

This Flutter application provides:
- **Dashboard Display**: Grid-based layout showing all smart home devices
- **Device Control**: Toggle devices ON/OFF with visual feedback
- **Brightness/Speed Control**: Adjust brightness for lights, speed for fans, and temperature for AC units
- **Device Details Screen**: Comprehensive view of each device with advanced controls
- **Add New Devices**: Dynamic device creation through an intuitive form
- **Responsive Design**: Adapts to various screen sizes (mobile, tablet, desktop)
- **Modern Theming**: Custom color scheme, typography, and Material Design 3

## 📁 Project Structure

```
lib/
├── main.dart                 # Application entry point with theme configuration
├── models/
│   └── device.dart          # Device model with enums and helper methods
├── screens/
│   ├── home_screen.dart         # Main dashboard screen
│   ├── device_details_screen.dart # Device details and control screen
│   └── add_device_screen.dart     # Add new device screen
├── widgets/
│   └── device_card.dart     # Reusable device card widget
├── constants/
│   └── app_theme.dart       # Theme, colors, typography, spacing
└── utils/
    └── (additional utilities as needed)
```

## 🎨 Design Features

### Theme Configuration
- **Primary Color**: Blue (#2196F3)
- **Accent Color**: Cyan (#00BCD4)
- **Success Color**: Green (#4CAF50)
- **Modern Material 3** design system
- Custom AppBar, Buttons, Cards, and Dialog styling

### Responsive Layout
- Uses `MediaQuery` for screen size detection
- `GridView` with dynamic `crossAxisCount` based on device width
- `Flexible` and `Expanded` widgets for responsive children
- Supports mobile (2 columns), tablet (2-3 columns), and desktop (3+ columns)

## 📦 Core Components

### 1. **Device Model** (`lib/models/device.dart`)
```dart
class Device {
  final String id;
  final String name;
  final DeviceType type;
  final String room;
  bool isOn;
  int brightness; // 0-100
}

enum DeviceType {
  light,
  fan,
  airConditioner,
  securityCamera,
}
```

### 2. **Device Card Widget** (`lib/widgets/device_card.dart`)
Features:
- Status toggle switch
- Device icon with visual indicators
- Scale animation on tap (GestureDetector)
- Real-time status text
- Device details display

### 3. **Home Screen** (`lib/screens/home_screen.dart`)
Features:
- AppBar with menu and profile icons
- Welcome section with greeting
- Quick statistics card (active devices, total devices)
- Responsive GridView of device cards
- FloatingActionButton to add new devices
- Dynamic list management with setState

### 4. **Device Details Screen** (`lib/screens/device_details_screen.dart`)
Features:
- Large device icon and information
- Current status with toggle switch
- Brightness/Speed/Temperature slider control
- Device information tiles
- Action buttons for navigation and control
- Real-time updates reflected in home screen

### 5. **Add Device Screen** (`lib/screens/add_device_screen.dart`)
Features:
- Device name input field
- Device type dropdown with icons
- Room/location dropdown selector
- Initial status toggle
- Form validation
- Success feedback with SnackBar

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (version 3.0.0 or higher)
- Dart SDK (bundled with Flutter)
- A code editor (VS Code, Android Studio, or IntelliJ)

### Installation Steps

1. **Navigate to project directory**
   ```bash
   cd "c:\Users\LENOVO\Desktop\smart home application"
   ```

2. **Get Flutter dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run
   ```

4. **Run on specific device/emulator**
   ```bash
   flutter run -d <device_id>
   ```

5. **Build for release**
   ```bash
   flutter build apk      # For Android
   flutter build ios      # For iOS
   ```

## 📱 Usage Guide

### Main Dashboard Screen
1. **View Devices**: All devices are displayed in a responsive grid layout
2. **Toggle Device**: Use the switch on each card to turn devices ON/OFF
3. **View Details**: Tap on a device card to navigate to the detailed view
4. **Add Device**: Press the FAB button to add a new device
5. **Quick Stats**: See the count of active devices and total devices

### Device Details Screen
1. **View Device Info**: See device type, location, and ID
2. **Control Status**: Toggle the switch to turn device ON/OFF
3. **Adjust Controls**: Use the slider to adjust brightness/speed/temperature
4. **Back Navigation**: Use the back button or system back to return to dashboard

### Add Device Screen
1. **Enter Device Name**: Type a descriptive name (e.g., "Living Room Light")
2. **Select Type**: Choose from Light, Fan, AC, or Security Camera
3. **Choose Location**: Select the room where the device is located
4. **Set Initial Status**: Toggle whether the device should start ON or OFF
5. **Add**: Press "Add Device" to create and add to dashboard

## 🎯 Key Features Implementation

### ✅ Stateful Widgets
- `HomeScreen`: Manages device list and state updates
- `DeviceCard`: Handles animation and visual feedback
- `DeviceDetailsScreen`: Manages device updates and slider changes
- `AddDeviceScreen`: Manages form inputs and validations

### ✅ Navigation
- `Navigator.push()`: For navigating to details and add device screens
- `Navigator.pop()`: For returning to previous screens
- Proper context management and route handling

### ✅ Gestures & Interactions
- `GestureDetector`: On device cards for tap detection
- `InkWell`: Can be added for additional tap effects
- `ScaleTransition`: Animation on card tap
- `Switch`: For ON/OFF toggle control
- `Slider`: For brightness/speed/temperature control

### ✅ Responsive Design
- MediaQuery for screen size detection
- Conditional layouts based on device width
- Flexible and Expanded widgets for relative sizing
- Padding and margins using spacing constants

### ✅ Theming & Styling
- Custom `ThemeData` with Material 3
- Centralized color palette
- Consistent typography system
- Reusable spacing constants
- Gradient backgrounds for emphasis

## 🎨 Customization Guide

### Change Primary Color
Edit `lib/constants/app_theme.dart`:
```dart
static const Color primaryColor = Color(0xFF2196F3); // Change this hex value
```

### Add New Device Type
1. Add to enum in `lib/models/device.dart`:
   ```dart
   enum DeviceType {
     light,
     fan,
     airConditioner,
     securityCamera,
     doorlock, // Add new type
   }
   ```

2. Add extension methods for display and icon
3. Update control logic in details screen

### Modify Grid Layout
In `lib/screens/home_screen.dart`:
```dart
final crossAxisCount = isMobile ? 2 : 3; // Adjust numbers
```

### Change Spacing
Edit `lib/constants/app_theme.dart`:
```dart
class AppSpacing {
  static const double md = 16.0; // Change this value
}
```

## 🔄 State Management Flow

```
HomeScreen (StatefulWidget)
    ├── devices List<Device>
    ├── _toggleDevice(id)
    ├── _updateDevice(device)
    └── DeviceCard widgets
        ├── onToggle callback → _toggleDevice
        └── onTap callback → navigate to DeviceDetailsScreen

DeviceDetailsScreen
    ├── _currentDevice
    ├── _updateDevice() → calls widget.onDeviceUpdate
    └── Updates reflected in HomeScreen
```

## 📊 Sample Device Data

The application comes with 6 pre-loaded sample devices:
1. **Living Room Light** - Light, ON, 75% brightness
2. **Bedroom Fan** - Fan, OFF, 50% speed
3. **Kitchen AC** - Air Conditioner, ON, 60% temperature
4. **Front Door Camera** - Security Camera, ON, 100% recording
5. **Bathroom Light** - Light, OFF, 50% brightness
6. **Study Room AC** - Air Conditioner, OFF, 70% temperature

## 🐛 Troubleshooting

### Issue: "Target of URI doesn't exist"
**Solution**: Run `flutter pub get` to fetch dependencies

### Issue: App doesn't run
**Solution**: 
1. Check Flutter installation: `flutter --version`
2. Run `flutter doctor` to diagnose issues
3. Update Flutter: `flutter upgrade`

### Issue: Layout issues on different screen sizes
**Solution**: Adjust breakpoints in HomeScreen:
```dart
final isMobile = MediaQuery.of(context).size.width < 600;
```

### Issue: Device list not updating
**Solution**: Ensure `setState()` is called after modifications:
```dart
setState(() {
  devices[index] = updatedDevice;
});
```

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Material Design 3](https://m3.material.io/)
- [Dart Language Guide](https://dart.dev/guides)
- [Flutter State Management](https://flutter.dev/docs/development/data-and-backend/state-mgmt)

## 🎓 Learning Outcomes

By working with this application, you'll learn:
- Building responsive Flutter UIs
- State management with StatefulWidget
- Navigation and routing
- Theme and styling customization
- Working with lists and grid layouts
- Handling user input and validation
- Animation and gesture detection
- Material Design principles

## 📝 Code Quality

The codebase follows:
- Dart naming conventions
- DRY (Don't Repeat Yourself) principles
- Clear separation of concerns
- Consistent formatting and structure
- Comprehensive comments and documentation

## 🎉 Next Steps

To extend this application, consider:
1. **Backend Integration**: Connect to a real API or Firebase
2. **User Authentication**: Add login/signup functionality
3. **Device Scheduling**: Allow users to schedule device actions
4. **Notifications**: Push notifications for device status changes
5. **Voice Control**: Integrate voice commands
6. **Data Persistence**: Store device configurations locally
7. **Multi-user Support**: Add room and user management
8. **Device History**: Track device usage and status history

## 📄 License

This project is provided as-is for educational purposes.

---

**Happy Coding! 🚀** Feel free to modify and extend this application for your needs.
