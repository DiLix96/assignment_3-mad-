# 🚀 Smart Home Dashboard - Complete Setup Guide

This guide will walk you through the entire process of setting up and running the Smart Home Dashboard Flutter application step by step.

## 📋 Prerequisites

Before you start, make sure you have:
- **Flutter SDK** installed (version 3.0.0 or higher)
- **Dart SDK** (comes bundled with Flutter)
- A code editor (VS Code, Android Studio, or IntelliJ IDEA)
- An emulator or physical device for testing

### Verify Installation

Open your terminal/command prompt and run:

```bash
flutter --version
dart --version
flutter doctor
```

All checks should show green checkmarks. If not, follow Flutter's [official installation guide](https://flutter.dev/docs/get-started/install).

---

## 📁 Step 1: Project Structure Overview

The project has been organized as follows:

```
smart home application/
├── lib/
│   ├── main.dart                        # Application entry point
│   ├── models/
│   │   └── device.dart                  # Device model & enums
│   ├── screens/
│   │   ├── home_screen.dart             # Main dashboard
│   │   ├── device_details_screen.dart   # Device control screen
│   │   └── add_device_screen.dart       # Add new device screen
│   ├── widgets/
│   │   └── device_card.dart             # Device card widget
│   ├── constants/
│   │   └── app_theme.dart               # Colors, theme, typography
│   └── utils/
├── pubspec.yaml                         # Project dependencies
├── analysis_options.yaml                # Dart linter rules
├── README.md                            # Comprehensive documentation
└── SETUP_GUIDE.md                       # This file
```

---

## 🔧 Step 2: Initial Setup

### 2.1 Navigate to Project Directory

**Windows (PowerShell):**
```powershell
cd "C:\Users\LENOVO\Desktop\smart home application"
```

**Mac/Linux:**
```bash
cd ~/Desktop/smart\ home\ application
```

### 2.2 Get Flutter Dependencies

This downloads all required packages defined in `pubspec.yaml`:

```bash
flutter pub get
```

You should see output like:
```
Running "flutter pub get" in smart_home_dashboard...
Resolving dependencies...
+ cupertino_icons 1.0.2
...
Got dependencies!
```

### 2.3 Verify Project Structure

Check that the `pubspec.lock` file was created:

```bash
dir  # Windows
ls   # Mac/Linux
```

---

## 📱 Step 3: Choose Your Target Device

### Option A: Use Android Emulator

1. Open Android Studio
2. Go to **Tools → Device Manager**
3. Create or launch a virtual device
4. In terminal:
   ```bash
   flutter emulators
   ```
5. Launch emulator:
   ```bash
   flutter emulators --launch Nexus_5X_API_31  # (or your emulator name)
   ```

### Option B: Use iOS Simulator (Mac Only)

```bash
open -a Simulator
```

### Option C: Connect Physical Device

1. Enable Developer Mode on your device
2. Connect via USB
3. Verify connection:
   ```bash
   flutter devices
   ```

---

## ▶️ Step 4: Run the Application

### 4.1 Basic Run Command

```bash
flutter run
```

This will:
- Compile the app
- Install it on the connected device
- Launch the application
- Enable hot reload for development

### 4.2 Run with Specific Device

```bash
flutter run -d <device_id>
```

Example:
```bash
flutter run -d emulator-5554
```

### 4.3 Run in Release Mode

For better performance (after development):

```bash
flutter run --release
```

---

## 🎯 Step 5: Understanding the Application Flow

### Architecture Diagram

```
main.dart (App Entry Point)
    ↓
SmartHomeApp (MaterialApp with Theme)
    ↓
HomeScreen (StatefulWidget)
    ├── AppBar (Menu + Profile)
    ├── Welcome Section
    ├── Quick Stats Card
    ├── GridView of DeviceCards
    │   └── Each DeviceCard
    │       ├── onToggle → toggles device state
    │       └── onTap → navigates to DeviceDetailsScreen
    ├── FAB → navigates to AddDeviceScreen
    │
    ├─→ DeviceDetailsScreen
    │   ├── Device Header with icon
    │   ├── Status Toggle
    │   ├── Brightness/Speed/Temp Slider
    │   └── Device Info Tiles
    │
    └─→ AddDeviceScreen
        ├── Device Name Input
        ├── Type Dropdown
        ├── Room Dropdown
        └── Initial Status Toggle
```

---

## 🎨 Step 6: Explore the Code Structure

### 6.1 Main Entry Point (`lib/main.dart`)

This file:
- Creates the MaterialApp
- Configures custom theme with colors and typography
- Sets home screen to HomeScreen

Key sections:
```dart
void main() {
  runApp(const SmartHomeApp());
}

class SmartHomeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(...),  // Custom theme
      home: const HomeScreen(),
    );
  }
}
```

### 6.2 Device Model (`lib/models/device.dart`)

Defines:
- `Device` class with properties (id, name, type, room, isOn, brightness)
- `DeviceType` enum (light, fan, airConditioner, securityCamera)
- Helper methods like `getStatusText()` and `copyWith()`

### 6.3 Device Card Widget (`lib/widgets/device_card.dart`)

Reusable card that:
- Displays device information
- Handles toggle switch
- Shows status with visual indicators
- Includes scale animation on tap
- Uses GestureDetector for interaction

### 6.4 Screens

**HomeScreen**: Main dashboard with device grid
**DeviceDetailsScreen**: Detailed view and control of individual device
**AddDeviceScreen**: Form to add new devices

### 6.5 Theme Constants (`lib/constants/app_theme.dart`)

Centralized styling with:
- `AppColors`: Color definitions
- `AppTypography`: Text styles
- `AppSpacing`: Padding/margin values
- `AppBorderRadius`: Corner radius values
- `AppElevation`: Shadow depths

---

## 🔄 Step 7: Development Workflow

### Hot Reload

After running `flutter run`, you can modify code and see changes instantly:

```bash
# In the running terminal, press 'r'
r  # Hot reload (keeps app state)
R  # Hot restart (resets app state)
q  # Quit
```

### Common Development Commands

```bash
# Check for errors/warnings
flutter analyze

# Format code
dart format lib/

# Get specific widget information
flutter inspect

# Build debug APK
flutter build apk --debug

# Clean build cache
flutter clean
```

---

## 🎮 Step 8: Using the Application

### HomeScreen Features

1. **Tap Menu Icon**: Shows example snackbar (expandable to real menu)
2. **Profile Icon**: Quick access to user profile (expandable)
3. **Device Cards**: 
   - Tap to view details
   - Toggle switch to turn on/off
   - See real-time status
4. **Quick Stats**: View total and active devices
5. **FAB (Add Device)**: Create new smart home devices

### DeviceDetailsScreen Features

1. **Large Device Display**: Shows device icon and information
2. **Status Toggle**: Main power switch
3. **Control Slider**: 
   - Brightness for lights
   - Speed for fans
   - Temperature for AC
   - Resolution for cameras
4. **Device Info**: View device type, location, ID, and last update
5. **Action Buttons**: Back and turn on/off controls

### AddDeviceScreen Features

1. **Device Name**: Enter custom name
2. **Device Type**: Select from 4 types with emoji icons
3. **Location**: Choose from predefined rooms or add new
4. **Initial Status**: Set device to ON or OFF
5. **Add/Cancel**: Submit or discard

---

## 🎨 Step 9: Customization Examples

### Change App Colors

Edit `lib/constants/app_theme.dart`:

```dart
class AppColors {
  static const Color primaryColor = Color(0xFF2196F3);  // Change this
  static const Color accentColor = Color(0xFF00BCD4);   // And this
}
```

Then run:
```bash
r  # Hot reload to see changes
```

### Add Custom Device Type

1. Update enum in `lib/models/device.dart`:
   ```dart
   enum DeviceType {
     light,
     fan,
     airConditioner,
     securityCamera,
     doorlock,  // Add new
   }
   ```

2. Add to extension methods:
   ```dart
   case DeviceType.doorlock:
     return 'Door Lock';
   case DeviceType.doorlock:
     return '🔐';
   ```

3. Update control logic in device_details_screen.dart

### Modify Responsive Breakpoint

In `lib/screens/home_screen.dart`:

```dart
final isMobile = MediaQuery.of(context).size.width < 600;
final crossAxisCount = isMobile ? 2 : 3;  // Change these numbers
```

---

## 🧪 Step 10: Testing

### Test on Different Screen Sizes

Use Flutter's device emulator features:

```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device_name>
```

### Manual Testing Checklist

- [ ] All devices display correctly in grid
- [ ] Toggle switches work smoothly
- [ ] Navigation to details screen works
- [ ] Slider adjustments update in real-time
- [ ] Back button returns to home
- [ ] Add device creates new device
- [ ] New device appears in grid
- [ ] App works on phone (portrait and landscape)
- [ ] App works on tablet

### Debug Mode Tips

```bash
# Run with verbose logging
flutter run -v

# Enable dart debug info
flutter run --verbose
```

---

## 📦 Step 11: Building for Release

### Build Android APK

```bash
flutter build apk
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Build iOS App

```bash
flutter build ios
# Output: build/ios/iphoneos/Runner.app
```

### Build for Web

```bash
flutter build web
# Output: build/web/
```

---

## 🐛 Step 12: Troubleshooting

### Problem: "Target of URI doesn't exist"

**Solution:**
```bash
flutter clean
flutter pub get
flutter run
```

### Problem: Emulator not responding

**Solution:**
```bash
# Restart adb
adb kill-server
adb start-server

# Or restart emulator
flutter emulators --launch <emulator_name>
```

### Problem: App not updating with hot reload

**Solution:**
1. Try hot restart: Press `R`
2. If that fails, run: `flutter run`

### Problem: Too many imports error

**Solution:**
```bash
flutter clean
flutter pub get
```

### Problem: Platform issues on Mac/Windows

**Solution:**
```bash
flutter config --no-enable-web
# or
flutter channel stable
flutter upgrade
```

---

## 📚 Step 13: Code Walkthrough Examples

### Creating a Device in Code

```dart
Device lightDevice = Device(
  id: '1',
  name: 'Living Room Light',
  type: DeviceType.light,
  room: 'Living Room',
  isOn: true,
  brightness: 75,
);
```

### Toggling Device State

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
```

### Navigation with Arguments

```dart
// Navigate to details screen
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => DeviceDetailsScreen(
      device: device,
      onDeviceUpdate: _updateDevice,
    ),
  ),
);

// Or with named routes (advanced)
Navigator.pushNamed(context, '/details', arguments: device);
```

---

## 🎓 Step 14: Learning Resources

### Study These Concepts

1. **StatefulWidget**: Manage device list state
2. **Navigation**: Navigate between screens
3. **Responsive Design**: Adapt to screen sizes
4. **Theming**: Apply custom colors and styles
5. **Gestures**: Handle user interactions
6. **Animations**: Scale, fade, slide animations

### Useful Links

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Guide](https://dart.dev/guides)
- [Material Design 3](https://m3.material.io/)
- [Flutter Cookbook](https://flutter.dev/docs/cookbook)

---

## ✅ Final Checklist

- [ ] Flutter installed and verified
- [ ] Project dependencies downloaded (`flutter pub get`)
- [ ] Code files created in correct structure
- [ ] Device/emulator connected
- [ ] App runs successfully (`flutter run`)
- [ ] Can navigate between screens
- [ ] Can toggle devices
- [ ] Can adjust sliders
- [ ] Can add new devices
- [ ] Responsive on different screen sizes

---

## 🎉 You're All Set!

Congratulations! You now have a fully functional Smart Home Dashboard application. 

### Next Steps:

1. **Experiment**: Try modifying colors, layouts, and functionality
2. **Extend**: Add new device types or features
3. **Integrate**: Connect to a real backend API
4. **Deploy**: Build and publish to app stores
5. **Share**: Show your amazing app to friends!

---

## 📞 Need Help?

If you encounter issues:

1. Check the README.md for more details
2. Run `flutter doctor` to diagnose problems
3. Check Flutter's official documentation
4. Search for error messages on Stack Overflow

---

**Happy Coding! 🚀**

---

**Last Updated**: 2025
**Flutter Version**: 3.0.0+
**Dart Version**: 3.0.0+
