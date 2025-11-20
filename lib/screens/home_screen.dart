import 'package:flutter/material.dart';
import '../constants/app_theme.dart';
import '../models/device.dart';
import '../widgets/device_card.dart';
import 'device_details_screen.dart';
import 'add_device_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Device> devices;

  @override
  void initState() {
    super.initState();
    _initializeSampleDevices();
  }

  void _initializeSampleDevices() {
    devices = [
      Device(
        id: '1',
        name: 'Living Room Light',
        type: DeviceType.light,
        room: 'Living Room',
        isOn: true,
        brightness: 75,
      ),
      Device(
        id: '2',
        name: 'Bedroom Fan',
        type: DeviceType.fan,
        room: 'Bedroom',
        isOn: false,
        brightness: 50,
      ),
      Device(
        id: '3',
        name: 'Kitchen AC',
        type: DeviceType.airConditioner,
        room: 'Kitchen',
        isOn: true,
        brightness: 60,
      ),
      Device(
        id: '4',
        name: 'Front Door Camera',
        type: DeviceType.securityCamera,
        room: 'Entrance',
        isOn: true,
        brightness: 100,
      ),
      Device(
        id: '5',
        name: 'Bathroom Light',
        type: DeviceType.light,
        room: 'Bathroom',
        isOn: false,
        brightness: 50,
      ),
      Device(
        id: '6',
        name: 'Study Room AC',
        type: DeviceType.airConditioner,
        room: 'Study Room',
        isOn: false,
        brightness: 70,
      ),
    ];
  }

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

  void _addNewDevice(Device newDevice) {
    setState(() {
      devices.add(newDevice);
    });
    Navigator.pop(context);
  }

  void _navigateToDetails(Device device) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DeviceDetailsScreen(
          device: device,
          onDeviceUpdate: _updateDevice,
        ),
      ),
    );
  }

  void _updateDevice(Device updatedDevice) {
    setState(() {
      final index = devices.indexWhere((d) => d.id == updatedDevice.id);
      if (index != -1) {
        devices[index] = updatedDevice;
      }
    });
  }

  void _navigateToAddDevice() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddDeviceScreen(
          onDeviceAdded: _addNewDevice,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 600;
    final crossAxisCount = isMobile ? 2 : 3;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Menu would open here'),
                duration: Duration(milliseconds: 500),
              ),
            );
          },
        ),
        title: const Text('Smart Home Dashboard'),
        actions: const [
          Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primaryLight,
              child: Icon(
                Icons.person,
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              _buildWelcomeSection(),
              const SizedBox(height: AppSpacing.lg),

              // Quick Stats
              _buildQuickStats(),
              const SizedBox(height: AppSpacing.lg),

              // Devices Grid/List
              _buildDevicesList(crossAxisCount),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToAddDevice,
        icon: const Icon(Icons.add),
        label: const Text('Add Device'),
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome Home!',
          style: AppTypography.displayMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          'Manage your smart devices with ease',
          style: AppTypography.bodyLarge.copyWith(
            color: AppColors.grey500,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickStats() {
    final onDevices = devices.where((d) => d.isOn).length;
    final totalDevices = devices.length;

    return Container(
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
            color: AppColors.primaryColor.withAlpha(77),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildStatItem('Active Devices', '$onDevices', Icons.check_circle),
          _buildStatItem('Total Devices', '$totalDevices', Icons.devices),
          _buildStatItem('Status', onDevices > 0 ? 'Active' : 'Idle',
              Icons.trending_up),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.white,
          size: 28,
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          value,
          style: AppTypography.headlineMedium.copyWith(
            color: AppColors.white,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: AppTypography.bodySmall.copyWith(color: AppColors.white.withAlpha(204)),),
      ],
    );
  }

  Widget _buildDevicesList(int crossAxisCount) {
    if (devices.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
          child: Column(
            children: [
              Icon(
                Icons.devices_other,
                size: 64,
                color: AppColors.grey300,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'No devices yet',
                style: AppTypography.headlineMedium.copyWith(
                  color: AppColors.grey500,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                'Add a device to get started',
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.grey500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return GridView.builder(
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
        final device = devices[index];
        return DeviceCard(
          device: device,
          onToggle: () => _toggleDevice(device.id),
          onTap: () => _navigateToDetails(device),
        );
      },
    );
  }
}
