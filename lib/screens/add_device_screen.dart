import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../models/device.dart';

class AddDeviceScreen extends StatefulWidget {
  final Function(Device) onDeviceAdded;

  const AddDeviceScreen({
    super.key,
    required this.onDeviceAdded,
  });

  @override
  State<AddDeviceScreen> createState() => _AddDeviceScreenState();
}

class _AddDeviceScreenState extends State<AddDeviceScreen> {
  late TextEditingController _deviceNameController;
  late TextEditingController _roomNameController;
  DeviceType _selectedType = DeviceType.light;
  bool _isDeviceOn = false;

  final List<String> _rooms = [
    'Living Room',
    'Bedroom',
    'Kitchen',
    'Bathroom',
    'Study Room',
    'Entrance',
    'Garage',
    'Balcony',
  ];

  late String _selectedRoom;

  @override
  void initState() {
    super.initState();
    _deviceNameController = TextEditingController();
    _roomNameController = TextEditingController();
    _selectedRoom = _rooms[0];
  }

  @override
  void dispose() {
    _deviceNameController.dispose();
    _roomNameController.dispose();
    super.dispose();
  }

  void _addDevice() {
    if (_deviceNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a device name'),
          backgroundColor: AppColors.errorColor,
        ),
      );
      return;
    }

    final newDevice = Device(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _deviceNameController.text,
      type: _selectedType,
      room: _selectedRoom,
      isOn: _isDeviceOn,
      brightness: 50,
    );

    widget.onDeviceAdded(newDevice);

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${newDevice.name} added successfully!'),
        backgroundColor: AppColors.successColor,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Add New Device'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              const SizedBox(height: AppSpacing.lg),

              // Form Section
              _buildFormSection(),
              const SizedBox(height: AppSpacing.lg),

              // Action Buttons
              _buildActionButtons(),
              const SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.accentColor,
            AppColors.primaryColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppBorderRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add a New Device',
            style: AppTypography.headlineMedium.copyWith(
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Expand your smart home by adding a new device',
            style: AppTypography.bodyMedium.copyWith(
              color: AppColors.white.withAlpha(230),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Device Name Field
        _buildFormGroup('Device Name', _buildDeviceNameField()),
        const SizedBox(height: AppSpacing.lg),

        // Device Type Dropdown
        _buildFormGroup('Device Type', _buildDeviceTypeDropdown()),
        const SizedBox(height: AppSpacing.lg),

        // Room Selection
        _buildFormGroup('Room/Location', _buildRoomDropdown()),
        const SizedBox(height: AppSpacing.lg),

        // Initial Status Toggle
        _buildFormGroup('Initial Status', _buildStatusToggle()),
      ],
    );
  }

  Widget _buildFormGroup(String label, Widget field) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        field,
      ],
    );
  }

  Widget _buildDeviceNameField() {
    return TextField(
      controller: _deviceNameController,
      decoration: InputDecoration(
        hintText: 'e.g., Living Room Light',
        prefixIcon: const Icon(Icons.devices),
        suffixIcon: _deviceNameController.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _deviceNameController.clear();
                  setState(() {});
                },
              ),
      ),
      onChanged: (value) => setState(() {}),
    );
  }

  Widget _buildDeviceTypeDropdown() {
    return Container(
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
                Text(
                  type.iconPath,
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(width: AppSpacing.md),
                Text(type.displayName),
              ],
            ),
          );
        }).toList(),
        onChanged: (DeviceType? newValue) {
          if (newValue != null) setState(() => _selectedType = newValue);
        },
      ),
    );
  }

  Widget _buildRoomDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(AppBorderRadius.md),
        border: Border.all(color: AppColors.grey300),
      ),
      child: DropdownButton<String>(
        value: _selectedRoom,
        isExpanded: true,
        underline: const SizedBox(),
        items: _rooms.map((room) {
          return DropdownMenuItem(
            value: room,
            child: Row(
              children: [
                const Icon(Icons.location_on, size: 18),
                const SizedBox(width: AppSpacing.md),
                Text(room),
              ],
            ),
          );
        }).toList(),
        onChanged: (String? newValue) {
          if (newValue != null) setState(() => _selectedRoom = newValue);
        },
      ),
    );
  }

  Widget _buildStatusToggle() => Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: _isDeviceOn ? AppColors.successColor.withAlpha(26) : AppColors.grey100,
          borderRadius: BorderRadius.circular(AppBorderRadius.md),
          border: Border.all(
            color: _isDeviceOn ? AppColors.successColor : AppColors.grey300,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Device Power', style: AppTypography.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(_isDeviceOn ? 'Turn on when added' : 'Turn off when added', style: AppTypography.bodySmall.copyWith(color: AppColors.grey500)),
              ],
            ),
            Switch(value: _isDeviceOn, onChanged: (value) => setState(() => _isDeviceOn = value)),
          ],
        ),
      );

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
            label: const Text('Cancel'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.grey300,
              foregroundColor: AppColors.black,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _addDevice,
            icon: const Icon(Icons.add_circle),
            label: const Text('Add Device'),
          ),
        ),
      ],
    );
  }
}
