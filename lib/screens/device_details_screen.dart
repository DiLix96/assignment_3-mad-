import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../models/device.dart';

class DeviceDetailsScreen extends StatefulWidget {
  final Device device;
  final Function(Device) onDeviceUpdate;

  const DeviceDetailsScreen({
    super.key,
    required this.device,
    required this.onDeviceUpdate,
  });

  @override
  State<DeviceDetailsScreen> createState() => _DeviceDetailsScreenState();
}

class _DeviceDetailsScreenState extends State<DeviceDetailsScreen> {
  late Device _currentDevice;

  @override
  void initState() {
    super.initState();
    _currentDevice = widget.device;
  }

  void _updateDevice(Device updatedDevice) {
    setState(() {
      _currentDevice = updatedDevice;
    });
    widget.onDeviceUpdate(updatedDevice);
  }

  void _toggleDevice() {
    final updated = _currentDevice.copyWith(isOn: !_currentDevice.isOn);
    _updateDevice(updated);
  }

  void _updateBrightness(int newBrightness) {
    final updated = _currentDevice.copyWith(brightness: newBrightness);
    _updateDevice(updated);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(_currentDevice.name),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Device Header Card
              _buildDeviceHeader(),
              const SizedBox(height: AppSpacing.lg),

              // Status Section
              _buildStatusSection(),
              const SizedBox(height: AppSpacing.lg),

              // Control Section (Brightness/Speed/Temperature)
              if (_currentDevice.isOn) ...[
                _buildControlSection(),
                const SizedBox(height: AppSpacing.lg),
              ],

              // Device Info Section
              _buildDeviceInfo(),
              const SizedBox(height: AppSpacing.lg),

              // Action Buttons
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceHeader() {
    return Card(
      elevation: AppElevation.lg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppBorderRadius.lg),
      ),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primaryColor.withAlpha(204),
              AppColors.primaryLight.withAlpha(153),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppBorderRadius.lg),
        ),
        child: Column(
          children: [
            // Large Device Icon
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                color: AppColors.white.withAlpha(51),
                shape: BoxShape.circle,
              ),
              child: Text(
                _currentDevice.type.iconPath,
                style: const TextStyle(fontSize: 64),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Device Name
            Text(
              _currentDevice.name,
              style: AppTypography.headlineMedium.copyWith(
                color: AppColors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),

            // Room and Type
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: AppColors.white.withAlpha(204),
                  size: 18,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  _currentDevice.room,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.white.withAlpha(230),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Icon(
                  Icons.devices_other,
                  color: AppColors.white.withAlpha(204),
                  size: 18,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  _currentDevice.type.displayName,
                  style: AppTypography.bodyMedium.copyWith(
                    color: AppColors.white.withAlpha(230),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status',
          style: AppTypography.titleLarge,
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
            color: _currentDevice.isOn ? AppColors.successColor.withAlpha(26) : AppColors.grey100,
            borderRadius: BorderRadius.circular(AppBorderRadius.md),
            border: Border.all(
              color: _currentDevice.isOn
                  ? AppColors.successColor
                  : AppColors.grey300,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _currentDevice.isOn ? 'Device is ON' : 'Device is OFF',
                    style: AppTypography.titleMedium.copyWith(
                      color: _currentDevice.isOn
                          ? AppColors.successColor
                          : AppColors.grey700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    _currentDevice.getStatusText(),
                    style: AppTypography.bodySmall,
                  ),
                ],
              ),
              Switch(
                value: _currentDevice.isOn,
                onChanged: (value) => _toggleDevice(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildControlSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _getControlLabel(),
          style: AppTypography.titleLarge,
        ),
        const SizedBox(height: AppSpacing.md),
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
            color: AppColors.primaryColor.withAlpha(13),
            borderRadius: BorderRadius.circular(AppBorderRadius.md),
            border: Border.all(
              color: AppColors.primaryColor.withAlpha(51),
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _getControlValue(),
                    style: AppTypography.headlineMedium.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor.withAlpha(26),
                      borderRadius: BorderRadius.circular(AppBorderRadius.sm),
                    ),
                    child: Text(
                      _getControlUnit(),
                      style: AppTypography.labelMedium.copyWith(
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Slider(
                value: _currentDevice.brightness.toDouble(),
                min: 0,
                max: 100,
                divisions: 10,
                label: '${_currentDevice.brightness}',
                onChanged: (value) {
                  _updateBrightness(value.toInt());
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Min',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.grey500,
                    ),
                  ),
                  Text(
                    'Max',
                    style: AppTypography.bodySmall.copyWith(
                      color: AppColors.grey500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDeviceInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Device Information',
          style: AppTypography.titleLarge,
        ),
        const SizedBox(height: AppSpacing.md),
        _buildInfoTile('Device Type', _currentDevice.type.displayName,
            Icons.devices_other),
        _buildInfoTile('Location', _currentDevice.room, Icons.location_on),
        _buildInfoTile('Device ID', _currentDevice.id, Icons.fingerprint),
        _buildInfoTile(
          'Last Updated',
          'Just now',
          Icons.schedule,
        ),
      ],
    );
  }

  Widget _buildInfoTile(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.grey100,
        borderRadius: BorderRadius.circular(AppBorderRadius.md),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primaryColor,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.bodySmall.copyWith(
                    color: AppColors.grey500,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  value,
                  style: AppTypography.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
            label: const Text('Back'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.grey300,
              foregroundColor: AppColors.black,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _toggleDevice,
            icon: Icon(_currentDevice.isOn ? Icons.power_off : Icons.power),
            label: Text(_currentDevice.isOn ? 'Turn Off' : 'Turn On'),
          ),
        ),
      ],
    );
  }

  String _getControlLabel() {
    switch (_currentDevice.type) {
      case DeviceType.light:
        return 'Brightness Control';
      case DeviceType.fan:
        return 'Speed Control';
      case DeviceType.airConditioner:
        return 'Temperature Control';
      case DeviceType.securityCamera:
        return 'Camera Settings';
    }
  }

  String _getControlValue() {
    switch (_currentDevice.type) {
      case DeviceType.light:
      case DeviceType.fan:
        return '${_currentDevice.brightness}';
      case DeviceType.airConditioner:
        final temp = 20 + (_currentDevice.brightness ~/ 10);
        return '$temp';
      case DeviceType.securityCamera:
        return '${_currentDevice.brightness}';
    }
  }

  String _getControlUnit() {
    switch (_currentDevice.type) {
      case DeviceType.light:
      case DeviceType.fan:
        return '%';
      case DeviceType.airConditioner:
        return '°C';
      case DeviceType.securityCamera:
        return 'Resolution %';
    }
  }
}
