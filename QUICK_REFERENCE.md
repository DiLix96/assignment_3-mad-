# 🎯 Quick Reference Guide - Smart Home Dashboard

**Quick tips and commands to get you started quickly!**

---

## ⚡ Quick Commands

### Installation & Setup
```bash
# Navigate to project
cd "C:\Users\LENOVO\Desktop\smart home application"

# Get dependencies
flutter pub get

# Run app
flutter run

# Clean and rebuild
flutter clean
flutter pub get
flutter run
```

### Development Commands
```bash
# Hot reload (keeps state)
r

# Hot restart (resets state)
R

# Check for errors
flutter analyze

# Format code
dart format lib/

# Quit app
q
```

### Build Commands
```bash
# Build APK for Android
flutter build apk

# Build iOS
flutter build ios

# Build Web
flutter build web
```

---

## 📁 File Locations Quick Reference

| Component | File Path |
|-----------|-----------|
| Main Entry | `lib/main.dart` |
| Device Model | `lib/models/device.dart` |
| Device Card | `lib/widgets/device_card.dart` |
| Home Screen | `lib/screens/home_screen.dart` |
| Details Screen | `lib/screens/device_details_screen.dart` |
| Add Device | `lib/screens/add_device_screen.dart` |
| Theme & Colors | `lib/constants/app_theme.dart` |

---

## 🎨 Color Quick Reference

```dart
AppColors.primaryColor       // Blue #2196F3
AppColors.accentColor        // Cyan #00BCD4
AppColors.successColor       // Green #4CAF50
AppColors.errorColor         // Red #E74C3C
AppColors.white              // White #FFFFFF
AppColors.black              // Black #212121
AppColors.grey300            // Light Gray
AppColors.grey500            // Medium Gray
AppColors.grey700            // Dark Gray
```

---

## 📏 Spacing Quick Reference

```dart
AppSpacing.xs   // 4px
AppSpacing.sm   // 8px
AppSpacing.md   // 16px
AppSpacing.lg   // 24px
AppSpacing.xl   // 32px
AppSpacing.xxl  // 48px
```

---

## 🔤 Typography Quick Reference

```dart
AppTypography.displayLarge      // 32px, Bold
AppTypography.displayMedium     // 28px, Bold
AppTypography.headlineLarge     // 24px, Bold
AppTypography.headlineMedium    // 20px, W600
AppTypography.titleLarge        // 18px, W600
AppTypography.titleMedium       // 16px, W600
AppTypography.bodyLarge         // 16px, Normal
AppTypography.bodyMedium        // 14px, Normal
AppTypography.bodySmall         // 12px, Normal
AppTypography.labelLarge        // 14px, W500
AppTypography.labelMedium       // 12px, W500
```

---

## 🔧 Common Customizations

### Change Primary Color
**File**: `lib/constants/app_theme.dart`
```dart
static const Color primaryColor = Color(0xFF2196F3);  // Change this
```

### Change Grid Columns
**File**: `lib/screens/home_screen.dart`
```dart
final crossAxisCount = isMobile ? 2 : 3;  // Adjust numbers
```

### Add New Device Type
**File**: `lib/models/device.dart`
```dart
enum DeviceType {
  light,
  fan,
  airConditioner,
  securityCamera,
  doorlock,  // Add new
}
```

### Change Spacing
**File**: `lib/constants/app_theme.dart`
```dart
class AppSpacing {
  static const double md = 16.0;  // Change this
}
```

---

## 📱 Screen Size Breakpoints

```dart
final isMobile = MediaQuery.of(context).size.width < 600;
```

- **Mobile**: < 600px → 2 columns
- **Tablet**: 600-1024px → 2-3 columns
- **Desktop**: > 1024px → 3+ columns

---

## 🎯 Key Classes & Methods

### Device Class
```dart
Device(
  id: String,
  name: String,
  type: DeviceType,
  room: String,
  isOn: bool,
  brightness: int,
)

// Methods
device.getStatusText()        // Get formatted status
device.copyWith(...)          // Create updated copy
```

### DeviceType Enum
```dart
DeviceType.light              // Light bulb
DeviceType.fan                // Fan
DeviceType.airConditioner     // AC unit
DeviceType.securityCamera     // Security camera

// Extension methods
type.displayName              // "Light", "Fan", etc.
type.iconPath                 // "💡", "🌀", etc.
```

### Navigation
```dart
// Go to screen
Navigator.push(context, MaterialPageRoute(...))

// Go back
Navigator.pop(context)

// Go back with result
Navigator.pop(context, result)
```

### State Management
```dart
// Update state
setState(() {
  devices[index] = updatedDevice;
})

// Add device
setState(() {
  devices.add(newDevice);
})
```

---

## 🎮 User Interaction Points

| Screen | Action | Result |
|--------|--------|--------|
| Home | Tap card | Navigate to details |
| Home | Toggle switch | Device ON/OFF |
| Home | Tap FAB | Navigate to add device |
| Details | Drag slider | Update brightness/speed/temp |
| Details | Tap toggle | Device ON/OFF |
| Details | Tap back | Navigate to home |
| Add Device | Fill form | Enable add button |
| Add Device | Tap add | Create device |

---

## 🐛 Quick Troubleshooting

| Problem | Solution |
|---------|----------|
| App won't run | `flutter clean` then `flutter pub get` |
| "Target of URI doesn't exist" | Run `flutter pub get` |
| Hot reload not working | Press `R` for hot restart |
| Layout issues | Check `MediaQuery` breakpoint |
| Colors wrong | Check `AppColors` in app_theme.dart |
| Spacing off | Check `AppSpacing` values |
| Device not showing | Ensure `device.isOn` is set |

---

## 📚 Important Files to Know

### `lib/main.dart`
- App entry point
- Theme configuration
- MaterialApp setup

### `lib/models/device.dart`
- Device data structure
- DeviceType enum
- Helper methods

### `lib/constants/app_theme.dart`
- All colors
- All text styles
- All spacing values
- Border radius values
- Elevation values

### `lib/screens/home_screen.dart`
- Main dashboard
- Device list management
- Navigation logic
- Grid layout

### `lib/screens/device_details_screen.dart`
- Device details view
- Slider control
- Device info display
- State updates

### `lib/screens/add_device_screen.dart`
- Add device form
- Validation logic
- Device creation

### `lib/widgets/device_card.dart`
- Reusable card widget
- Animation logic
- Toggle handling

---

## 🚀 Performance Tips

✅ Use `GridView.builder()` for list rendering
✅ Call `setState()` only for changed data
✅ Dispose controllers in `dispose()`
✅ Use `const` constructors
✅ Keep widgets small and focused
✅ Use `SingleChildScrollView` for small content
✅ Lazy load with `itemBuilder`

---

## 🎨 Design Tips

✅ Use `AppColors` for all colors
✅ Use `AppTypography` for all text
✅ Use `AppSpacing` for all margins/padding
✅ Use `AppBorderRadius` for corners
✅ Use `AppElevation` for shadows
✅ Maintain visual hierarchy
✅ Keep margins consistent
✅ Test on different screen sizes

---

## 📖 Documentation Quick Links

| Document | Purpose |
|----------|---------|
| README.md | Overview & features |
| SETUP_GUIDE.md | Installation & setup |
| FEATURES.md | Feature details |
| CODE_SNIPPETS.md | Code examples |
| PROJECT_SUMMARY.md | Completion checklist |
| QUICK_REFERENCE.md | This file |

---

## 💡 Pro Tips

1. **Before making changes**: Back up your code
2. **Testing layout**: Use `flutter run` with `flutter inspector`
3. **Visual debugging**: Add `Container(color: Colors.red)` temporarily
4. **Performance**: Use `flutter run --profile` to test
5. **Device testing**: Connect physical device for real testing
6. **Version control**: Consider using Git for tracking changes

---

## ✨ Common Tasks

### Add a New Room
**File**: `lib/screens/add_device_screen.dart`
```dart
final List<String> _rooms = [
  'Living Room',
  'Bedroom',
  'Kitchen',
  'New Room',  // Add here
];
```

### Change Button Color
**File**: `lib/main.dart` or individual screens
```dart
backgroundColor: AppColors.accentColor,  // Use AppColors
```

### Update Device Status
**File**: `lib/screens/home_screen.dart`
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

---

## 🎯 Learning Path

1. **Start**: Read README.md
2. **Setup**: Follow SETUP_GUIDE.md
3. **Explore**: Run and test the app
4. **Learn**: Read FEATURES.md
5. **Code**: Review CODE_SNIPPETS.md
6. **Modify**: Make small customizations
7. **Extend**: Add new features

---

## 📊 Project Metrics

- **Lines of Code**: 1,500+
- **Dart Files**: 8
- **Main Screens**: 3
- **Widgets**: 5
- **Device Types**: 4
- **Documentation Pages**: 6
- **Code Examples**: 50+

---

## 🎉 Quick Win Ideas

Try these to get familiar with the code:

1. Change the primary color ← Easiest
2. Add a new room to the dropdown
3. Change grid columns
4. Modify the welcome message
5. Add a new device type ← Challenge
6. Change spacing values
7. Modify typography sizes
8. Add a custom button style ← Advanced

---

## 💬 Feedback Indicators

In app, when you:
- ✅ Toggle device → see immediate color change
- ✅ Tap card → see scale animation
- ✅ Add device → see success snackbar
- ✅ Adjust slider → see live value update
- ✅ Navigate → see smooth transition

---

## 🎓 Key Concepts to Remember

1. **Responsive**: Use `MediaQuery` for screen sizes
2. **State**: Use `setState()` to update UI
3. **Navigation**: Use `Navigator.push()` and `pop()`
4. **Theming**: Centralize colors and styles
5. **Widgets**: Keep them small and reusable
6. **Gestures**: Use `GestureDetector` for taps
7. **Animation**: Use `AnimationController` for effects

---

## ⏱️ Estimated Times

| Task | Time |
|------|------|
| Install Flutter | 30 mins |
| Clone/setup project | 5 mins |
| Run app | 2 mins |
| Explore app | 10 mins |
| Read documentation | 30 mins |
| Make first customization | 5 mins |
| Add new feature | 30+ mins |

---

## 🔐 Best Practices

✅ Always use `const` for constructors
✅ Use `final` for non-changing variables
✅ Organize imports (dart, package, relative)
✅ Use meaningful variable names
✅ Add comments for complex logic
✅ Keep methods small and focused
✅ Handle errors properly
✅ Test on real devices

---

## 📞 Quick Help

**App won't run?**
```bash
flutter clean
flutter pub get
flutter run
```

**Need to see errors?**
```bash
flutter run -v
```

**Want to format code?**
```bash
dart format lib/
```

**Check code quality?**
```bash
flutter analyze
```

---

## 🎉 You're Ready!

Now you know:
- How to set up and run the app
- Where to find key components
- How to make quick customizations
- How to extend functionality
- Where to find detailed docs

**Start exploring and building! 🚀**

---

**Remember**: When in doubt, check the detailed documentation!

- **General questions** → README.md
- **Setup issues** → SETUP_GUIDE.md
- **Feature details** → FEATURES.md
- **Code examples** → CODE_SNIPPETS.md

---

*Last updated: November 20, 2025*
*Quick Reference v1.0*
